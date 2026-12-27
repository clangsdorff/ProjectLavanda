# Both checks follow SMARTMANAGER_CONFIG_PACKAGE_NAME, which also switches Device care to the China app
SMALI_PATCH "system" "system/framework/framework.jar" \
    "smali_classes6/com/samsung/android/rune/CoreRune.smali" "replace" \
    '<clinit>()V' \
    'sput-boolean v2, Lcom/samsung/android/rune/CoreRune;->FW_SUPPORT_APPLOCK:Z' \
    'const/4 v2, 0x1\n\n    sput-boolean v2, Lcom/samsung/android/rune/CoreRune;->FW_SUPPORT_APPLOCK:Z'
SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "smali_classes2/com/samsung/android/settings/usefulfeature/applock/AppLockPreferenceController.smali" "replace" \
    'getAvailabilityStatus()I' \
    'sget-boolean p0, Lcom/samsung/android/settings/Rune;->SUPPORT_SMARTMANAGER_CN:Z' \
    'const/4 p0, 0x1'
SMALI_PATCH "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" \
    "smali_classes2/com/honeyspace/common/Rune.smali" "replace" \
    '<clinit>()V' \
    'sput-boolean v1, Lcom/honeyspace/common/Rune;->SUPPORT_APP_LOCK:Z' \
    'const/4 v1, 0x1\n\n    sput-boolean v1, Lcom/honeyspace/common/Rune;->SUPPORT_APP_LOCK:Z'
