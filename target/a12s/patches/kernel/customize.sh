for IMG in boot.img dtbo.img; do
    LOG "- Extracting $IMG.lz4"
    EVAL "rm -f \"$WORK_DIR/kernel/$IMG\""
    EVAL "lz4 -d \"$MODPATH/$IMG.lz4\" \"$WORK_DIR/kernel/$IMG\""
done

# The A12s has neither partition, the A14 firmware ships both
for IMG in vendor_boot.img init_boot.img; do
    [ -f "$WORK_DIR/kernel/$IMG" ] || continue
    LOG "- Removing $IMG"
    EVAL "rm -f \"$WORK_DIR/kernel/$IMG\""
done

unset IMG
