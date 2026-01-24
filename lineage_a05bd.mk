$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)
$(call inherit-product, device/sts/a05bd/device.mk)

PRODUCT_DEVICE := a05bd
PRODUCT_NAME := lineage_a05bd
PRODUCT_BRAND := benesse
PRODUCT_MODEL := a05bd
PRODUCT_MANUFACTURER := sts

PRODUCT_GMS_CLIENTID_BASE := android-sts-tottori

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="lineage_a05bd-user 12 S 20251126 release-keys"

BUILD_FINGERPRINT := benesse/a05bd/a05bd:12/S/20251126:user/release-keys
