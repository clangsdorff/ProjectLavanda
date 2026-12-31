# Do not log every netlink address event as an error
HEX_PATCH "$WORK_DIR/vendor/lib64/libsec-ril.so" \
    "c80240b9fc0300aa1f0500712b01005442410494650b4079e20300aa20008052" \
    "c80240b9fc0300aa1f0500710900001442410494650b4079e20300aa20008052"
