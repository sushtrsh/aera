TRUSTONIC_ROOT := $(DEVICE_PATH)/recovery/prebuilt/trustonic
TRUSTONIC_COPY_FILES := \
    $(TRUSTONIC_ROOT)/gatekeeper-service:recovery/root/system/bin/android.hardware.gatekeeper-service.trustonic \
    $(TRUSTONIC_ROOT)/keymint-service:recovery/root/system/bin/android.hardware.security.keymint@3.0-service.trustonic \
    $(TRUSTONIC_ROOT)/mcDriverDaemon:recovery/root/system/bin/mcDriverDaemon \
    $(TRUSTONIC_ROOT)/wmt_loader:recovery/root/system/bin/wmt_loader \
    $(TRUSTONIC_ROOT)/wmt_launcher:recovery/root/system/bin/wmt_launcher \
    $(TRUSTONIC_ROOT)/wlan_assistant:recovery/root/system/bin/wlan_assistant \
    $(TRUSTONIC_ROOT)/lib64/libMcClient.so:recovery/root/system/lib64/libMcClient.so \
    $(TRUSTONIC_ROOT)/lib64/libtneclient.so:recovery/root/system/lib64/libtneclient.so \
    $(TRUSTONIC_ROOT)/lib64/libtranlog.so:recovery/root/system/lib64/libtranlog.so \
    $(TRUSTONIC_ROOT)/lib64/libcrypto.so:recovery/root/system/lib64/libcrypto.so \
    $(TRUSTONIC_ROOT)/lib64/libnl.so:recovery/root/system/lib64/libnl.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.gatekeeper-V1-ndk.so:recovery/root/system/lib64/android.hardware.gatekeeper-V1-ndk.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.security.keymint-V3-ndk.so:recovery/root/system/lib64/android.hardware.security.keymint-V3-ndk.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.security.keymint-V4-ndk.so:recovery/root/system/lib64/android.hardware.security.keymint-V4-ndk.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.security.rkp-V1-ndk.so:recovery/root/system/lib64/android.hardware.security.rkp-V1-ndk.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.security.sharedsecret-V1-ndk.so:recovery/root/system/lib64/android.hardware.security.sharedsecret-V1-ndk.so \
    $(TRUSTONIC_ROOT)/lib64/android.hardware.security.secureclock-V1-ndk.so:recovery/root/system/lib64/android.hardware.security.secureclock-V1-ndk.so
TRUSTONIC_COPY_FILES += $(foreach f,$(shell find $(TRUSTONIC_ROOT)/mcRegistry -type f -name '*.drbin'),$(f):recovery/root/system/vendor/app/mcRegistry/$(notdir $(f)))
TRUSTONIC_COPY_FILES += $(foreach f,$(shell find $(TRUSTONIC_ROOT)/firmware -type f),$(f):recovery/root/etc/firmware/$(notdir $(f)))
PRODUCT_COPY_FILES += $(TRUSTONIC_COPY_FILES)
