# Copyright (c) 2026 Langsdorff
# SPDX-License-Identifier: GPL-3.0-or-later

# Debloat list for Galaxy A12s (a12s)
# - Add entries inside the specific partition containing that file (<PARTITION>_DEBLOAT+="")
# - DO NOT add the partition name at the start of any entry (eg. "/system/dpolicy_system")
# - DO NOT add a slash at the start of any entry (eg. "/dpolicy_system")

# Store-downloadable apps trimmed to fit the 5.68 GB super partition
PRODUCT_DEBLOAT+="
app/SpeechServicesByGoogle
priv-app/Velvet
"

SYSTEM_DEBLOAT+="
system/etc/default-permissions/default-permissions-com.samsung.accessory.budsunitemgr.xml
system/etc/permissions/privapp-permissions-com.samsung.accessory.budsunitemgr.xml
system/priv-app/BudsUniteManager
"
