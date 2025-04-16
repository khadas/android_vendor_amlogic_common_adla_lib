LOCAL_PATH := $(call my-dir)
TA_UUID := 5dc33b6a-216d-4641-a834-b3f3aa1accb8
TA_SUFFIX := .ta

ifneq ($(PLATFORM_TDK_VERSION), 24)
	ifeq ($(filter $(BOARD_AML_SOC_TYPE),S905X5 S905D5),)
		LOCAL_TA := v3/signed/$(TA_UUID)$(TA_SUFFIX)
	else
		LOCAL_TA := v3/dev/$(BOARD_AML_SOC_TYPE)/$(TA_UUID)$(TA_SUFFIX)
	endif

	include $(CLEAR_VARS)
	LOCAL_SRC_FILES := $(LOCAL_TA)
	LOCAL_MODULE := $(TA_UUID)
	LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0 legacy_by_exception_only legacy_proprietary
	LOCAL_LICENSE_CONDITIONS := by_exception_only notice restricted proprietary by_exception_only
	LOCAL_MODULE_SUFFIX := $(TA_SUFFIX)
	LOCAL_STRIP_MODULE := false
	LOCAL_MODULE_CLASS := SHARED_LIBRARIES
	LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/lib/teetz
	include $(BUILD_PREBUILT)
	include $(CLEAR_VARS)
	LOCAL_MODULE := tee_adla_ta
	LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0 legacy_by_exception_only legacy_proprietary
	LOCAL_LICENSE_CONDITIONS := by_exception_only notice restricted proprietary by_exception_only
	LOCAL_MODULE_TAGS := optional
	LOCAL_MODULE_CLASS := SHARED_LIBRARIES
	LOCAL_REQUIRED_MODULES := $(TA_UUID)
	include $(BUILD_PHONY_PACKAGE)
endif