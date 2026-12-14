#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from haotian device
$(call inherit-product, device/xiaomi/haotian/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit from products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := haotian
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 24101PNB7C
PRODUCT_NAME := lineage_haotian

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 17 CP2A.260605.016 17OS4.0.261112.215521019.QCPECN.S release-keys" \
    BuildFingerprint=Xiaomi/haotian/miproduct:17/CP2A.260605.016/OS4.0.4.0.XOBCNXM:user/release-keys \
    DeviceProduct=haotian \
    SystemName=haotian_global
    
# GMS
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
