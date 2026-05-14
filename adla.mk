




# BOARD_ADLA_SERVICE_ENABLE := true

# useless, searched all the sourcecode, it useless
# if need this, must use PRODUCT_NN_CHIP_ID, must specified this is used for NN.
#PRODUCT_CHIP_ID := ADLA_S6

# PRODUCT_PACKAGES += android.hardware.neuralnetworks-service-aidl-driver
ifeq ($(BOARD_ADLA_SERVICE_ENABLE), true)
    PRODUCT_PACKAGES += android.hardware.neuralnetworks-service-aidl-driver
endif

# should not add depended libraries to PRODUCT_PACKAGES!!!
PRODUCT_PACKAGES += \
        libadla_nnrt \
        libadla \
        libadla_compiler \
        libnnsdk \
        libnndemo \
        libGPUsdk \
        libXNNPACKsdk \
        libAmlTFDelegate \
	libcompiler_adla \
	libllmsdk




# new policy for selinux
ifeq ($(TARGET_SELINUX_LEGACY), false)

BOARD_SEPOLICY_DIRS += vendor/amlogic/common/adla_lib/sepolicy

endif
