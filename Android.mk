LOCAL_PATH := $(call my-dir)

ifeq ($(call my-dir),$(LOCAL_PATH))
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
