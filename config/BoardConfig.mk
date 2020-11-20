# Allow forcing a custom build fingerprint
ifneq ($(TARGET_FORCE_BUILD_FINGERPRINT),)
BUILD_FINGERPRINT := $(TARGET_FORCE_BUILD_FINGERPRINT)
endif

include vendor/aos/config/BoardConfigKernel.mk

ifeq ($(BOARD_USES_QCOM_HARDWARE),true)
include vendor/aos/config/BoardConfigQcom.mk
endif

include vendor/aos/config/BoardConfigSoong.mk

# Namespace for fwk-detect
TARGET_FWK_DETECT_PATH ?= hardware/qcom-caf/common
PRODUCT_SOONG_NAMESPACES += \
    $(TARGET_FWK_DETECT_PATH)/fwk-detect
