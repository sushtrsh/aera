#!/bin/bash
# Set X6885 packaging
if [ "${AERA_BUILD_DEVICE:-}" = "X6885" ]; then
    export AERA_VENDOR_BOOT_RECOVERY=1
    export AERA_VIRTUAL_AB_DEVICE=1
    export AERA_ALLOW_EARLY_SETTINGS_LOAD=1
    export AERA_USE_BUSYBOX_BINARY=1
    export AERA_SETTINGS_ROOT_DIRECTORY="/sdcard/AERA"
    export AERA_MAINTAINER="sushtrsh"
fi
