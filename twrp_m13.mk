#
# SPDX-License-Identifier: Apache-2.0
#
# OrangeFox para o Samsung Galaxy M13 (SM-M135M, m13)

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/samsung/m13/device.mk)

PRODUCT_DEVICE := m13
PRODUCT_NAME := twrp_m13
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M135M
PRODUCT_MANUFACTURER := samsung
PRODUCT_RELEASE_NAME := Galaxy M13
