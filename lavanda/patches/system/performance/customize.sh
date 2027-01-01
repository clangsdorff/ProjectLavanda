TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

# Stock firmwares of devices with a slow GPU do not have this flag
if [ ! "$(GET_FLOATING_FEATURE_CONFIG "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/etc/floating_feature.xml" "SEC_FLOATING_FEATURE_GRAPHICS_SUPPORT_3D_SURFACE_TRANSITION_FLAG")" ]; then
    for f in "$MODPATH/gpu/SystemUI.apk/"*.patch; do
        APPLY_PATCH "system_ext" "priv-app/SystemUI/SystemUI.apk" "$f"
    done
fi

# No hardware AV1 decoder
if ! grep -q -i -P 'name="(?!c2\.android\.|omx\.google\.)[^"]*(av1[^"]*decoder|decoder[^"]*av1)' "$WORK_DIR/vendor/etc/media_codecs"*.xml; then
    APPLY_PATCH "system" "system/framework/framework.jar" \
        "$MODPATH/codec/framework.jar/0001-MediaCodecInfo-let-Meta-apps-use-the-platform-dav1d.patch"
    SET_PROP "system" "debug.dav1d.numthreads" "6"
fi

if ! grep -q -r "mkdir /dev/cpuset/sf$" "$WORK_DIR/vendor/etc/init" "$WORK_DIR/system/system/etc/init"; then
    APPLY_PATCH "system" "system/framework/ssrm.jar" \
        "$MODPATH/cpuset/ssrm.jar/0001-CustomFrequencyManagerService-drop-the-SF-cpuset-hin.patch"
fi

if ! grep -q -r "mkdir /dev/cpuset/foreground-boost$" "$WORK_DIR/vendor/etc/init" "$WORK_DIR/system/system/etc/init" && \
        grep -q -F '"foreground-boost' "$WORK_DIR/system/system/etc/task_profiles.json"; then
    LOG "- Remapping missing foreground-boost cpuset to foreground_window in /system/system/etc/task_profiles.json"
    python3 - "$WORK_DIR/system/system/etc/task_profiles.json" <<'EOF'
import json
import sys

path = sys.argv[1]
with open(path, "r", encoding="utf-8") as f:
    text = f.read()

updated = text.replace('"Path": "foreground-boost"', '"Path": "foreground_window"')
updated = updated.replace('"File": "foreground-boost/cpus"', '"File": "foreground_window/cpus"')

if updated != text:
    json.loads(updated)
    with open(path, "w", encoding="utf-8") as f:
        f.write(updated)
EOF
fi

# Leave half of the cores to the UI while apps are compiled in the background
if [ ! "$(GET_PROP "vendor" "dalvik.vm.background-dex2oat-cpu-set")" ]; then
    SET_PROP "system" "dalvik.vm.background-dex2oat-cpu-set" "0,1,2,3"
    SET_PROP "system" "dalvik.vm.background-dex2oat-threads" "4"
fi

# AudioPolicyManager::initialize() sets log.tag.APM_AudioPolicyManager back to V
HEX_PATCH "$WORK_DIR/system/system/lib64/libaudiopolicymanagerdefault.so" \
    "60f9ffd000202e9161f9ffb021403091864a0094" "60f9ffd000202e9161f9ffb0214030911f2003d5"

unset TARGET_FIRMWARE_PATH
