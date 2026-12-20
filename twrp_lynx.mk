# Inherit from common AOSP/TWRP configuration
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/google/lynx/device.mk)

PRODUCT_DEVICE := lynx
PRODUCT_NAME := twrp_lynx
PRODUCT_BRAND := google
PRODUCT_MODEL := Pixel 7a
PRODUCT_MANUFACTURER := google

BUILD_FINGERPRINT := google/generic_system_google/generic:17/CP3A.261005.002.A1/16269273:user/release-keys
