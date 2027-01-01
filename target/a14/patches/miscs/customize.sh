# Do not log every netlink address event as an error
HEX_PATCH "$WORK_DIR/vendor/lib64/libsec-ril.so" \
    "c80240b9fc0300aa1f0500712b010054" \
    "c80240b9fc0300aa1f05007109000014"
