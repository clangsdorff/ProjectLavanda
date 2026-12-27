if [[ "$TARGET_CODENAME" != "a13" ]] && [[ "$TARGET_CODENAME" != "a12s" ]]; then
    LOG "\033[0;33m! Nothing to do\033[0m"
    return 0
fi

# [
GET_URL()
{
    _CHECK_NON_EMPTY_PARAM "ASSET" "$1" || return 1

    local KERNEL_URL="https://api.github.com/repos/clangsdorff/langsdorffkernel-a13/releases/latest"
    local AUTH=()

    # The API allows only 60 anonymous requests per hour and IP
    [ "$GITHUB_TOKEN" ] && AUTH=("-H" "Authorization: Bearer $GITHUB_TOKEN")

    curl -sL --retry 3 "${AUTH[@]}" "$KERNEL_URL" | jq -r --arg i "$1" '.assets[] | select(.name | test($i)) | .browser_download_url' | head -n 1
}

# Same fs_config/file_context clean-up as scripts/extract_fw.sh
REPLACE_PARTITION()
{
    local PARTITION="$1"
    local IMAGE="$2"
    local MOUNT="$TMP_DIR/mnt_$PARTITION"
    local FS_CONFIG="$WORK_DIR/configs/fs_config-$PARTITION"
    local FILE_CONTEXT="$WORK_DIR/configs/file_context-$PARTITION"

    LOG "- Replacing /$PARTITION"
    EVAL "rm -rf \"$WORK_DIR/$PARTITION\""

    EXTRACT_IMAGE "$IMAGE" "$WORK_DIR/$PARTITION" "$MOUNT" "$FS_CONFIG" "$FILE_CONTEXT" || ABORT "Failed to extract $PARTITION image"
    [ -d "$WORK_DIR/$PARTITION/lost+found" ] && rm -rf "$WORK_DIR/$PARTITION/lost+found"

    sort -o "$FS_CONFIG" "$FS_CONFIG"
    sort -o "$FILE_CONTEXT" "$FILE_CONTEXT"
    sed -i "s|$MOUNT|/$PARTITION|g" "$FILE_CONTEXT"
    sed -i -e "s|$MOUNT | |g" -e "s|$MOUNT|$PARTITION|g" "$FS_CONFIG"
    sed -i -e "s|\.|\\\.|g" -e "s|\+|\\\+|g" -e "s|\[|\\\[|g" \
        -e "s|\]|\\\]|g" -e "s|\*|\\\*|g" "$FILE_CONTEXT"
}
# ]

if [ -d "$TMP_DIR" ]; then
    EVAL "rm -rf \"$TMP_DIR\""
fi
EVAL "mkdir -p \"$TMP_DIR\""

if [[ "$TARGET_CODENAME" == "a13" ]]; then
    VENDOR_ARCHIVE_URL="$(GET_URL "_vendor\.zip$")"
    ODM_IMAGE_URL="$(GET_URL "_odm\.img$")"

    if [ ! "$VENDOR_ARCHIVE_URL" ]; then
        ABORT "Failed to fetch vendor archive URL"
    fi
    if [ ! "$ODM_IMAGE_URL" ]; then
        ABORT "Failed to fetch odm image URL"
    fi

    DOWNLOAD_FILE "$VENDOR_ARCHIVE_URL" "$TMP_DIR/vendor.zip"
    DOWNLOAD_FILE "$ODM_IMAGE_URL" "$TMP_DIR/odm.img"
else
    # Split to stay under the GitHub file size limit
    EVAL "cat \"$SRC_DIR/target/a12s/vendor/vendor.zip.\"* > \"$TMP_DIR/vendor.zip\""
fi

LOG "- Extracting vendor.zip"
EVAL "unzip -q \"$TMP_DIR/vendor.zip\" -d \"$TMP_DIR/vendor\""
EVAL "rm -f \"$TMP_DIR/vendor.zip\""

VENDOR_IMAGE="$(find "$TMP_DIR/vendor" -type f -name "*.img" ! -name "odm.img" | head -n 1)"
if [ ! "$VENDOR_IMAGE" ]; then
    ABORT "No image found in vendor archive"
fi

# Set by scripts/internal/create_work_dir.sh from the source firmware
SOUND_PROPS="ringtone notification_sound alarm_alert media_sound ringtone_2 notification_sound_2"
SOUND_VALUES=()
for p in $SOUND_PROPS; do
    SOUND_VALUES+=("$(GET_PROP "$WORK_DIR/vendor/build.prop" "ro.config.$p")")
done

REPLACE_PARTITION "vendor" "$VENDOR_IMAGE"
# The A12s archive ships odm.img next to the vendor image
[ -f "$TMP_DIR/odm.img" ] || EVAL "mv \"$TMP_DIR/vendor/odm.img\" \"$TMP_DIR/odm.img\""
REPLACE_PARTITION "odm" "$TMP_DIR/odm.img"

i=0
for p in $SOUND_PROPS; do
    if [ "${SOUND_VALUES[$i]}" ]; then
        SET_PROP "vendor" "ro.config.$p" "${SOUND_VALUES[$i]}"
    fi
    i=$((i + 1))
done

for p in vendor_dlkm odm_dlkm system_dlkm; do
    [ -d "$WORK_DIR/$p" ] || continue
    LOG "- Removing /$p"
    EVAL "rm -rf \"$WORK_DIR/$p\""
    EVAL "rm -f \"$WORK_DIR/configs/fs_config-$p\" \"$WORK_DIR/configs/file_context-$p\""
done

EVAL "rm -rf \"$TMP_DIR\""

unset VENDOR_ARCHIVE_URL ODM_IMAGE_URL VENDOR_IMAGE SOUND_PROPS SOUND_VALUES i p
unset -f GET_URL REPLACE_PARTITION
