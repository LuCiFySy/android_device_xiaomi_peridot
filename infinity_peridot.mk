$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

WITH_GAPPS := false
INFINITY_MAINTAINER := "Saurabh Yadav"
TARGET_HAS_UDFPS := true
TARGET_SCREEN_WIDTH := 1080

$(call inherit-product, vendor/infinity/config/common_full_phone.mk)
$(call inherit-product, device/xiaomi/peridot/device.mk)

PRODUCT_NAME := infinity_peridot
PRODUCT_DEVICE := peridot
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := POCO
PRODUCT_MODEL := 24069PC21G
PRODUCT_SYSTEM_NAME := peridot_global
PRODUCT_SYSTEM_DEVICE := peridot

PRODUCT_PACKAGES += \
    LMOFreeform \
    LMOFreeformSidebar

PRODUCT_PACKAGES += \
    LawnchairPrebuilt \
    LuCiFySyMessages \
    LunarisDolby

# Peridot Infinity-X follow-up fixes
$(call inherit-product, hardware/dolby/dolby.mk)
# Keep the MIUI camera port; remove the LineageOS Aperture app.
PRODUCT_PACKAGES -= Aperture
