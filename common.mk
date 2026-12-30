COMMON_PATH := device/xiaomi/sm8350-common

$(call inherit-product-if-exists, vendor/xiaomi/sm8350-common/sm8350-common-vendor.mk)

PRODUCT_SOONG_NAMESPACES += \
    $(COMMON_PATH)
