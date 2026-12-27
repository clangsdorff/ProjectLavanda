LOG_STEP_IN "- Add camera libs"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libMultiFrameProcessing10.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libFood.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libFoodDetector.camera.samsung.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libface_landmark_lite.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
EVAL "echo \"libFood.camera.samsung.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt\""
EVAL "echo \"libFoodDetector.camera.samsung.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt\""
EVAL "echo \"libMultiFrameProcessing10.camera.samsung.so\" >> \"$WORK_DIR/system/system/etc/public.libraries-camera.samsung.txt\""
# The source lib only exports ARC_HDR_*_V4, mfhdr.arcsoft.v1 needs the stock one
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libhigh_dynamic_range.arcsoft.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

LOG_STEP_IN "- Add FM Radio libs"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libfmradio_jni.so" 0 0 644 "u:object_r:system_lib_file:s0"
ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libfmradio_jni.so" 0 0 644 "u:object_r:system_lib_file:s0"
LOG_STEP_OUT

LOG_STEP_IN "- Adding missing MIDAS blobs"
ADD_TO_WORK_DIR "a73xqxx" "vendor" "etc/midas" 0 2000 755 "u:object_r:vendor_configs_file:s0"
ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" "etc/VslMesDetector" 0 2000 755 "u:object_r:vendor_configs_file:s0"
LOG_STEP_OUT

ADD_TO_WORK_DIR "$SOURCE_FIRMWARE" "vendor" "etc/singletake/ClarityScorer" 0 2000 755 "u:object_r:vendor_configs_file:s0"

if [ -f "$WORK_DIR/vendor/etc/init/sec-nfc-service.rc" ] && \
        grep -q "^on property:ro.vendor.nfc.feature.chipname=SLSI$" "$WORK_DIR/vendor/etc/init/sec-nfc-service.rc"; then
    LOG "- Guarding nfc_hal_service with NFC hardware SKU"
    EVAL "sed -i '/^on property:ro.vendor.nfc.feature.chipname=SLSI$/,\$d' \"$WORK_DIR/vendor/etc/init/sec-nfc-service.rc\""
    EVAL "printf '%s\n' \
        'on property:ro.vendor.nfc.feature.chipname=SLSI && property:ro.boot.hardware.sku=hce' \
        '    start nfc_hal_service' \
        'on property:ro.vendor.nfc.feature.chipname=SLSI && property:ro.boot.hardware.sku=hceese' \
        '    start nfc_hal_service' \
        'on property:ro.vendor.nfc.feature.chipname=SLSI && property:ro.boot.hardware.sku=hcesim' \
        '    start nfc_hal_service' \
        'on property:ro.vendor.nfc.feature.chipname=SLSI && property:ro.boot.hardware.sku=hcesimese' \
        '    start nfc_hal_service' \
        >> \"$WORK_DIR/vendor/etc/init/sec-nfc-service.rc\""
fi
