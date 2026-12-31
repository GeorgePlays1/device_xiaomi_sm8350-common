#
# Copyright (C) 2021-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

COMMON_PATH := device/xiaomi/sm8350-common

# Get non-open-source check from vendor/lineage
$(call inherit-product-if-exists, vendor/xiaomi/sm8350-common/sm8350-common-vendor.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(COMMON_PATH)/overlay

# Shipping API level (adjust to match your HyperOS / vendor baseline)
PRODUCT_SHIPPING_API_LEVEL := 30

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(COMMON_PATH) \
    vendor/xiaomi/sm8350-common

# Screen density
TARGET_SCREEN_HEIGHT ?= 2400
TARGET_SCREEN_WIDTH ?= 1080

# Init / Platform properties
PRODUCT_PACKAGES += \
    android.hardware.boot@1.1-impl-qti \
    android.hardware.boot@1.1-impl-qti.recovery

# Inherit common LineageOS / QTI fragments when building inside AOSP
$(call inherit-product-if-exists, hardware/qcom-caf/sm8350/display/config/display-product.mk)
$(call inherit-product-if-exists, hardware/qcom-caf/sm8350/media/config/media-product.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_ENABLE_UFFD_GC := false
