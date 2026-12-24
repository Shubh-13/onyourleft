LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_MODULE := oyl_sqlite
LOCAL_SRC_FILES := oyl_sqlite.c
LOCAL_LDLIBS := -ldl
include $(BUILD_SHARED_LIBRARY)
