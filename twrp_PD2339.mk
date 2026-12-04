# Copyright (C) 2026 The TWRP Open Source Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# Inherit some common Twrp stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from PD2339 device
$(call inherit-product, device/vivo/PD2339/device.mk)

PRODUCT_DEVICE := PD2339
PRODUCT_NAME := twrp_PD2339
PRODUCT_BRAND := vivo
PRODUCT_MODEL := V2339A
PRODUCT_MANUFACTURER := vivo
BUILD_FINGERPRINT := vivo/PD2339/PD2339:16/BP2A.250605.031.A3/compiler260908202554:user/release-keys