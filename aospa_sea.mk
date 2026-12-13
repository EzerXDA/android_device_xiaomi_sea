#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-FileCopyrightText: The PenguinOS Project
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_sea,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base_telephony.mk)

# Inherit from device configuration
$(call inherit-product, device/xiaomi/sea/device.mk)

# Inherit from AOSPA / PenguinOS configuration
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_DEVICE := sea
PRODUCT_NAME := aospa_sea
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := Redmi Note 12S
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_SYSTEM_NAME := ocean_global
PRODUCT_SYSTEM_DEVICE := ocean

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Boot animation resolution
TARGET_BOOT_ANIMATION_RES := 1080

PRODUCT_PRODUCT_PROPERTIES += \
    ro.product.marketname=Redmi Note 12S

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 15 AP3A.240905.015.A2 OS2.0.212.0.VHZMIXM release-keys" \
    BuildFingerprint=Redmi/ocean_global/ocean:15/AP3A.240905.015.A2/OS2.0.212.0.VHZMIXM:user/release-keys \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME) \
    SystemDevice=$(PRODUCT_SYSTEM_DEVICE) \
    SystemName=$(PRODUCT_SYSTEM_NAME)

endif
