# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# SEC Floating Feature configuration file for Samsung Exynos 850 devices (s5e3830)

# Enable Easy mode
SEC_FLOATING_FEATURE_SETTINGS_SUPPORT_EASY_MODE=TRUE

# Disable Samsung DeX
SEC_FLOATING_FEATURE_COMMON_SUPPORT_DESKTOP_WINDOWING=

# Disable Bixby
SEC_FLOATING_FEATURE_COMMON_SUPPORT_BIXBY=

# Enable Dolby Atmos on the speaker
SEC_FLOATING_FEATURE_AUDIO_CONFIG_SOUNDALIVE_VERSION=spk_stereo

# Boost the CPU during biometric unlock
SEC_FLOATING_FEATURE_LOCKSCREEN_CONFIG_POLICY_LIST=bio_unlock_booster

# Enable SDHMS enhanced CPU responsiveness callbacks
SEC_FLOATING_FEATURE_SYSTEM_SUPPORT_ENHANCED_CPU_RESPONSIVENESS=TRUE

# Prewarm camera and enable selfie lens distortion correction
SEC_FLOATING_FEATURE_CAMERA_SUPPORT_PREWARMING_LEVEL=1
SEC_FLOATING_FEATURE_CAMERA_SUPPORT_CAPTURE_SELFIE_CORRECTION=TRUE
