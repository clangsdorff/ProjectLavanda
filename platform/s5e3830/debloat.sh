# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# Debloat list for Samsung Exynos 850 devices (s5e3830)
# - Add entries inside the specific partition containing that file (<PARTITION>_DEBLOAT+="")
# - DO NOT add the partition name at the start of any entry (eg. "/system/dpolicy_system")
# - DO NOT add a slash at the start of any entry (eg. "/dpolicy_system")

# Apps debloat
PRODUCT_DEBLOAT+="
app/GoogleLocationHistory
app/com.google.mainline.telemetry
etc/permissions/carrierwifi.xml
etc/sysconfig/carrierwifi-sysconfig.xml
etc/sysconfig/google_xr_projected.xml
priv-app/AndroidGlassesCore
priv-app/CarrierWifi
priv-app/HotwordEnrollmentOKGoogleEx4CORTEXM55
priv-app/HotwordEnrollmentXGoogleEx4CORTEXM55
"

# system_ext clean-up
SYSTEM_EXT_DEBLOAT+="
app/ModemLogging
etc/permissions/com.android.hotwordenrollment.common.util.xml
framework/com.android.hotwordenrollment.common.util.jar
"

# Cover and wireless charger features
SYSTEM_DEBLOAT+="
system/etc/permissions/com.sec.feature.cover.clearcameraviewcover.xml
system/etc/permissions/com.sec.feature.cover.flip.xml
system/etc/permissions/com.sec.feature.cover.ledbackcover.xml
system/etc/permissions/com.sec.feature.cover.nfcledcover.xml
system/etc/permissions/com.sec.feature.cover.sview.xml
system/etc/permissions/com.sec.feature.cover.xml
system/etc/permissions/com.sec.feature.nfc_authentication_cover.xml
system/etc/permissions/com.sec.feature.wirelesscharger_authentication.xml
"

# Xclipse GPU driver stubs
SYSTEM_DEBLOAT+="
system/priv-app/DevGPUDriver-EX2200
system/priv-app/GameDriver-EX2200
"

# Samsung DeX
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.sec.android.app.desktoplauncher.xml
system/etc/permissions/privapp-permissions-com.sec.android.desktopmode.uiservice.xml
system/priv-app/DesktopModeUiService
system/priv-app/KnoxDesktopLauncher
"

# Samsung AR Emoji
SYSTEM_DEBLOAT+="
system/cameradata/aremoji-feature.xml
system/etc/permissions/com.samsung.feature.aremoji_v2.xml
system/etc/permissions/privapp-permissions-com.samsung.android.aremoji.xml
system/priv-app/AREmoji
system/priv-app/StickerFaceARAvatar
"

# Bixby
SYSTEM_DEBLOAT+="
system/app/BixbyWakeup
system/app/VisionIntelligence3.7
system/etc/permissions/privapp-permissions-com.samsung.android.app.interpreter.xml
system/etc/permissions/privapp-permissions-com.samsung.android.bixby.agent.xml
system/etc/permissions/privapp-permissions-com.samsung.android.bixby.wakeup.xml
system/etc/permissions/privapp-permissions-com.samsung.android.visionintelligence_v3.7.xml
system/etc/permissions/signature-permissions-com.samsung.android.app.interpreter.xml
system/etc/permissions/signature-permissions-com.samsung.android.bixby.agent.xml
system/etc/permissions/signature-permissions-com.samsung.android.visionintelligence_v3.7.xml
system/etc/sysconfig/bixbyagent.xml
system/priv-app/Bixby
system/priv-app/BixbyInterpreter
system/priv-app/BixbyVisionFramework3.5
"

# TEEgris TUI
SYSTEM_DEBLOAT+="
system/app/TEEgrisTuiService
system/etc/sysconfig/preinstalled-packages-com.samsung.sec.android.teegris.tui_service.xml
system/lib64/libtui_service_jni.so
"

# Doze exemptions of AI services
SYSTEM_DEBLOAT+="
system/etc/sysconfig/samsungcoreservices.xml
system/etc/sysconfig/samsungintellivoiceservice.xml
"

# Link to Windows
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.microsoft.appmanager.xml
system/etc/permissions/privapp-permissions-com.samsung.android.mdx.xml
system/priv-app/LinkToWindowsService
system/priv-app/YourPhone_Stub
"

# Samsung Smart Suggestions
SYSTEM_DEBLOAT+="
system/etc/default-permissions/default-permissions-com.samsung.android.smartsuggestions.xml
system/etc/permissions/privapp-permissions-com.samsung.android.smartsuggestions.xml
system/etc/sysconfig/samsungsmartsuggestions.xml
system/priv-app/SamsungSmartSuggestions
"

# Knox enterprise and MDM
SYSTEM_DEBLOAT+="
system/app/BBCAgent
system/app/MDMApp
system/app/UniversalMDMClient
system/etc/default-permissions/default-permissions-com.sec.enterprise.knox.cloudmdm.smdms.xml
system/etc/permissions/privapp-permissions-com.samsung.android.knox.attestation.xml
system/etc/permissions/privapp-permissions-com.samsung.android.knox.er.xml
system/etc/permissions/privapp-permissions-com.samsung.android.knox.kpecore.xml
system/etc/permissions/signature-permissions-com.sec.enterprise.knox.cloudmdm.smdms.xml
system/priv-app/EnhancedAttestationAgent
system/priv-app/KPECore
system/priv-app/KnoxERAgent
"

# Telemetry and diagnostics
SYSTEM_DEBLOAT+="
system/bin/ewlogd
system/bin/rdxd
system/etc/init/dsms.rc
system/etc/init/ewlogd.rc
system/etc/init/libdsms.rc
system/etc/init/rdxd.rc
system/etc/permissions/privapp-permissions-com.samsung.android.networkdiagnostic.xml
system/etc/permissions/privapp-permissions-com.sec.epdgtestapp.xml
system/priv-app/NetworkDiagnostic
system/priv-app/SmartEpdgTestApp
"

# Unused system services
SYSTEM_DEBLOAT+="
system/app/BrightnessBackupService
system/app/PrivateAccessTokens
system/app/VTCameraSetting
system/app/ccinfo
system/etc/default-permissions/default-permissions-com.samsung.android.vtcamerasettings.xml
system/etc/permissions/privapp-permissions-com.samsung.android.privateaccesstokens.xml
"
