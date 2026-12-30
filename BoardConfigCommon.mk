COMMON_PATH := device/xiaomi/sm8350-common

# Architecture (Snapdragon 888 / SM8350)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := armeabi-v7a
TARGET_CPU_VARIANT := kryo385

# Boot / VBMeta defaults (override per-device if needed)
BOARD_BOOTIMG_HEADER_VERSION := 3
BOARD_INCLUDE_DTB_IN_BOOTIMG := true

# Platform
TARGET_BOARD_PLATFORM := lahaina
