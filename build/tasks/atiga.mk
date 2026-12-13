# Copyright (C) 2017 Unlegacy-Android
# Copyright (C) 2017 The LineageOS Project
# Copyright (C) 2018 The PixelExperience Project
# Copyright (C) 2023 The AtigaOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

CUSTOM_TARGET_PACKAGE := $(PRODUCT_OUT)/aos-$(CUSTOM_VERSION)-$(CUSTOM_BUILD)-$(CUSTOM_BUILD_TYPE).zip

.PHONY: atiga
atiga: $(INTERNAL_OTA_PACKAGE_TARGET)
	$(hide) mv $(INTERNAL_OTA_PACKAGE_TARGET) $(CUSTOM_TARGET_PACKAGE)
	$(hide) $(MD5SUM) $(CUSTOM_TARGET_PACKAGE) | sed "s|$(PRODUCT_OUT)/||" > $(CUSTOM_TARGET_PACKAGE).md5sum
	@echo "Package Complete: $(CUSTOM_TARGET_PACKAGE)"
	@echo ""
	@echo -e "----------------------------------------------------------------------------------"
	@echo -e ""
	@echo -e "                      ▄▄▄     ▄▄▄█████▓ ██▓  ▄████  ▄▄▄                           "
	@echo -e "                     ▒████▄   ▓  ██▒ ▓▒▓██▒ ██▒ ▀█▒▒████▄                         "
	@echo -e "                     ▒██  ▀█▄ ▒ ▓██░ ▒░▒██▒▒██░▄▄▄░▒██  ▀█▄                       "
	@echo -e "                     ░██▄▄▄▄██░ ▓██▓ ░ ░██░░▓█  ██▓░██▄▄▄▄██                      "
	@echo -e "                      ▓█   ▓██▒ ▒██▒ ░ ░██░░▒▓███▀▒ ▓█   ▓██▒                     "
	@echo -e "                      ▒▒   ▓▒█░ ▒ ░░   ░▓   ░▒   ▒  ▒▒   ▓▒█░                     "
	@echo -e "                      ▒   ▒▒ ░   ░     ▒ ░  ░   ░   ▒   ▒▒ ░                      "
	@echo -e "                       ░   ▒    ░       ▒ ░░ ░   ░   ░   ▒                        "
	@echo -e "                           ░  ░         ░        ░       ░  ░                     "
	@echo -e ""
	@echo -e "----------------------------------------------------------------------------------"
	@echo -e "                              Your AtigaOS is ready!                              "
	@echo -e ""
	@echo -e "Package : $(CUSTOM_TARGET_PACKAGE)"
	@echo -e "MD5     : `cat $(CUSTOM_TARGET_PACKAGE).md5sum | cut -d ' ' -f 1`"
	@echo -e "Size    : `du -h $(CUSTOM_TARGET_PACKAGE) | cut -f 1`"
	@echo -e "----------------------------------------------------------------------------------"
	@echo -e "" >&2
