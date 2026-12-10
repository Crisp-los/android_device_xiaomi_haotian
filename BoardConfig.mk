#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/haotian

# Inherit from sm8750-common
include device/xiaomi/sm8750-common/BoardConfigCommon.mk

# Display
TARGET_SCREEN_DENSITY := 600

# Kernel
TARGET_KERNEL_CONFIG += vendor/xiaomi/haotian.config
TARGET_KERNEL_ADDITIONAL_FLAGS += CONFIG_HAOTIAN_DTB=y
# Match the stock four-slot reference clock for the CS35L43 amplifiers.
TARGET_KERNEL_ADDITIONAL_FLAGS += CFLAGS_cs35l43.o=-DCONFIG_TARGET_PRODUCT_HAOTIAN

# Select the existing dual-CS35L43 secondary TDM link for the sound card.
TARGET_KERNEL_ADDITIONAL_FLAGS += CFLAGS_sun.o=-DCONFIG_TARGET_PRODUCT_DADA
TARGET_MERGE_DTBOS_WILDCARD := haotian-sm8750-overlay

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/configs/properties/odm.prop

# Inherit from the proprietary version
include vendor/xiaomi/haotian/BoardConfigVendor.mk

# Device-specific vibrator policy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
