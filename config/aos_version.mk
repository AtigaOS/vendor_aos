# Set all versions
CUSTOM_BUILD_TYPE ?= EXPERIMENTAL

CUSTOM_PLATFORM_VERSION := 10.0
CUSTOM_VERSION_PROP := Quercia
CUSTOM_VERSION_RELEASE := 1

CUSTOM_VERSION_APPEND_TIME_OF_DAY := true
ifdef IS_RELEASE
    CUSTOM_VERSION_APPEND_TIME_OF_DAY := false
endif

ifeq ($(CUSTOM_VERSION_APPEND_TIME_OF_DAY),true)
    CUSTOM_BUILD_DATE_UTC := $(shell date -u +%Y%m%d_%H%M%S)
else
    CUSTOM_BUILD_DATE_UTC := $(shell date -u +%Y%m%d)
endif

ifeq ($(CUSTOM_VERSION_APPEND_TIME_OF_DAY),true)
    CUSTOM_BUILD_DATE := $(shell date +%Y%m%d_%H%M%S)
else
    CUSTOM_BUILD_DATE := $(shell date +%Y%m%d)
endif

TARGET_PRODUCT_SHORT := $(subst aos_,,$(CUSTOM_BUILD))

CUSTOM_VERSION := $(shell echo $(CUSTOM_VERSION_PROP) | tr A-Z a-z)-$(CUSTOM_BUILD_DATE)_r$(CUSTOM_VERSION_RELEASE)

CUSTOM_PROPERTIES := \
    id.my.atigaos.version=$(CUSTOM_VERSION_PROP) \
    id.my.atigaos.version.display=$(CUSTOM_VERSION) \
    id.my.atigaos.build_date=$(CUSTOM_BUILD_DATE) \
    id.my.atigaos.build_date_utc=$(CUSTOM_BUILD_DATE_UTC) \
    id.my.atigaos.build_type=$(CUSTOM_BUILD_TYPE)
