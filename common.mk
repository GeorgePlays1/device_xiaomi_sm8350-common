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

# Inherit common LineageOS / QTI fragments when building inside AOSP
$(call inherit-product-if-exists, hardware/qcom-caf/sm8350/display/config/display-product.mk)
$(call inherit-product-if-exists, hardware/qcom-caf/sm8350/media/config/media-product.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_ENABLE_UFFD_GC := false

PRODUCT_COPY_FILES += \
    device/xiaomi/sm8350-common/rootdir/etc/fstab.default:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.default \
    device/xiaomi/sm8350-common/rootdir/etc/fstab.default:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.default

# Source-built HALs
$(call inherit-product, hardware/qcom-caf/common/common.mk)
PRODUCT_SOONG_NAMESPACES += hardware/xiaomi vendor/qcom/opensource/usb/etc

PRODUCT_PACKAGES += \
    android.hardware.audio@6.0-impl \
    android.hardware.audio.effect@6.0-impl \
    android.hardware.audio.service \
    audio.primary.lahaina \
    android.hardware.boot-service.qti \
    android.hardware.boot-service.qti.recovery \
    android.hardware.graphics.mapper@3.0-impl-qti-display \
    android.hardware.graphics.mapper@4.0-impl-qti-display \
    vendor.qti.hardware.display.allocator-service \
    vendor.qti.hardware.display.composer-service \
    vendor.qti.hardware.memtrack-service \
    android.hardware.drm-service.clearkey \
    android.hardware.health-service.qti \
    android.hardware.power-service-qti \
    android.hardware.sensors-service.xiaomi-multihal \
    android.hardware.usb-service.qti \
    android.hardware.usb.gadget-service.qti \
    android.hardware.wifi-service \
    hostapd \
    libwifi-hal-qcom \
    wpa_supplicant \
    wpa_supplicant.conf

# Display config libraries
PRODUCT_SOONG_NAMESPACES += \
    vendor/qcom/opensource/commonsys-intf/display \
    vendor/qcom/opensource/display
