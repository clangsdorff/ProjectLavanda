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
