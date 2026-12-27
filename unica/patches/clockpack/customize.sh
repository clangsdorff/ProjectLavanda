SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

SOURCE_HAS_CLOCKPACK="$(test -f "$FW_DIR/$SOURCE_FIRMWARE_PATH/system/system/etc/permissions/privapp-permissions-com.samsung.android.app.clockpack.xml" && echo "true" || echo "false")"
TARGET_HAS_CLOCKPACK="$(test -f "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/etc/permissions/privapp-permissions-com.samsung.android.app.clockpack.xml" && echo "true" || echo "false")"

if ! $SOURCE_HAS_CLOCKPACK; then
    if $TARGET_HAS_CLOCKPACK; then
        # Keep the source AODService_v80 (One UI 8.5) instead of replacing it
        # with the older gta9pxxx ClockPack_v80 (One UI 8.0 8.9.15.56), which
        # breaks DressRoom (WallpaperBundlesItem NPE) and FaceWidget
        # (table_settings SQLite error). Deleting AOD_ITEM disables AOD.
        SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FRAMEWORK_CONFIG_AOD_ITEM" --delete
    else
        LOG "\033[0;33m! Nothing to do\033[0m"
    fi
else
    if ! $TARGET_HAS_CLOCKPACK; then
        ABORT "Missing patch for condition (SOURCE_HAS_CLOCKPACK: [$SOURCE_HAS_CLOCKPACK], TARGET_HAS_CLOCKPACK: [$TARGET_HAS_CLOCKPACK]). Aborting"
    fi
fi

unset SOURCE_FIRMWARE_PATH TARGET_FIRMWARE_PATH SOURCE_HAS_CLOCKPACK TARGET_HAS_CLOCKPACK
