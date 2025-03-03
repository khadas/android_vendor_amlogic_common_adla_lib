LOCAL_PATH := $(call my-dir)


ADLA_MAKEFILES += $(LOCAL_PATH)/ta/Android.mk
ifeq ($(BOARD_ADLA_SERVICE_ENABLE), true)
ADLA_MAKEFILES += $(LOCAL_PATH)/service/Android.mk
endif

include $(ADLA_MAKEFILES)
