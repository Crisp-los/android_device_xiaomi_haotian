#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Select the device-owned Cirrus vibrator instead of the common QTI HAL.
TARGET_USES_CS40L26_VIBRATOR := true

# Inherit from sm8750-common
$(call inherit-product, device/xiaomi/sm8750-common/common.mk)

# Get non-open-source specific aspects
$(call inherit-product, vendor/xiaomi/haotian/haotian-vendor.mk)

# Camera
PRODUCT_COPY_FILES += \
    device/xiaomi/haotian/configs/init/vendor.qti.camera.provider-service_64.rc:$(TARGET_COPY_OUT_ODM)/etc/init/vendor.qti.camera.provider-service_64.rc

ODM_MANIFEST_FILES += \
    device/xiaomi/haotian/vintf/manifest_camera.xml

# Fingerprint
# Both ultrasonic sensor vendors (Qualcomm QFS4008 / Goodix) are supported by
# the generic hardware/xiaomi AIDL wrapper, and both stock HAL modules use the
# Xiaomi V2 legacy ABI.
$(call soong_config_set,XIAOMI_BIOMETRICS_FINGERPRINT,IMPL_VER,V2)

PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.xiaomi \
    libudfpshandler

# AIDL NDK libraries the stock HAL modules link against
PRODUCT_PACKAGES += \
    android.hardware.biometrics.common-V4-ndk.vendor \
    android.hardware.biometrics.fingerprint-V5-ndk.vendor \
    android.hardware.keymaster-V4-ndk.vendor

# Extension services registered by the stock HAL modules
ODM_MANIFEST_FILES += \
    device/xiaomi/haotian/vintf/manifest_fingerprint.xml

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.fingerprint.xml

# Display: stock haotian panel brightness/nits/HBM calibration. Without this
# the display config falls back to the framework arrays and the auto-brightness
# mapping is not created.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/display_id_4630946654109872275.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946654109872275.xml

# Overlays
PRODUCT_PACKAGES += \
    ApertureResHaotian \
    FrameworksResHaotian \
    SettingsOverlayHaotian \
    SystemUIResHaotian
    
# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# CS40L26 vibrator
PRODUCT_PACKAGES += \
    android.hardware.vibrator-service.xiaomi-sm8750

# Dependency metadata for the stock Cirrus modules (extracted separately).
PRODUCT_COPY_FILES += \
    device/xiaomi/haotian/configs/vibrator/modules.dep:$(TARGET_COPY_OUT_VENDOR)/etc/vibrator/modules-4k/modules.dep

PRODUCT_PACKAGES += toolbox_vendor
