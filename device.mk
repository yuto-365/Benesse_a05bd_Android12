PRODUCT_SHIPPING_API_LEVEL := 29


TARGET_IS_TABLET := true
TARGET_HAS_NO_RADIO := true
TARGET_FLATTEN_APEX := true
PRODUCT_COMPRESSED_APEX := false
TARGET_NO_TELEPHONY := true

PRODUCT_PROPERTY_OVERRIDES += ro.apex.updatable=false
PRODUCT_PROPERTY_OVERRIDES += ro.kernel.ebpf.supported=false

FINAL_BUILD_PROPERTIES += \
    ro.carrier=wifi-only \
    ro.kernel.android.checkjni=0 \
    ro.build.characteristics=tablet \
    ro.hardware=mt8168 \
    ro.telephony.disable=true \
    persist.bandwidth.enable=0 \
    ro.com.android.mobiledata=false

PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-impl.recovery \
    android.hardware.health@2.1-service \
    android.hardware.bluetooth@1.0-service-mediatek \
    android.hardware.light@2.0-service-mediatek \
    android.hardware.audio@4.0-service-mediatek \
    android.hardware.audio.effect@4.0-service-mediatek \
    android.hardware.wifi@1.0-service \
    android.hardware.wifi@1.0-service-mediatek \
    wpa_supplicant \
    wificond \
    libwifi \
    libwpa_client \
    wpa_supplicant_legacy \
    dhcpclient \
    hostapd \
    libnetutils \
    libdpm \
    libnl \
    libpcap \
    wifi-service \
    WifiOverlay

PRODUCT_ENFORCE_RRO_TARGETS := *


PRODUCT_CHARACTERISTICS := tablet

PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.build.product=a05bd \
    ro.product.device=365Device_a05bd \
    ro.product.locale=ja-JP \
    ro.build.system_root_image=true \
    persist.sys.locale=ja-JP \
    ro.treble.enabled=true \
    ro.build.characteristics=tablet \
    ro.product.first_api_level=29 \

PRODUCT_PROPERTY_OVERRIDES += \
    qemu.hw.mainkeys=0

PRODUCT_PACKAGES += \
    fstab.mt8168


PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)


$(call inherit-product, vendor/sts/a05bd/a05bd-vendor.mk)


PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/etc/init.ago.rc:vendor/etc/init/init.ago.rc \
    $(LOCAL_PATH)/etc/init.connectivity.rc:vendor/etc/init/init.connectivity.rc \
    $(LOCAL_PATH)/etc/init.modem.rc:vendor/etc/init/init.modem.rc \
    $(LOCAL_PATH)/etc/init.mt8168.rc:vendor/etc/init/init.mt8168.rc \
    $(LOCAL_PATH)/etc/init.mt8168.usb.rc:vendor/etc/init/init.mt8168.usb.rc \
    $(LOCAL_PATH)/etc/init.project.rc:vendor/etc/init/init.project.rc \
    $(LOCAL_PATH)/etc/init.sensor_1_0.rc:vendor/etc/init/init.sensor_1_0.rc \
    $(LOCAL_PATH)/etc/meta_init.connectivity.rc:vendor/etc/init/meta_init.connectivity.rc \
    $(LOCAL_PATH)/etc/meta_init.modem.rc:vendor/etc/init/meta_init.modem.rc \
    $(LOCAL_PATH)/etc/meta_init.project.rc:vendor/etc/init/meta_init.project.rc \
    $(LOCAL_PATH)/etc/meta_init.rc:vendor/etc/init/meta_init.rc \
    $(LOCAL_PATH)/etc/multi_init.rc:vendor/etc/init/multi_init.rc \
    $(LOCAL_PATH)/etc/fstab.mt8168:vendor/etc/fstab.mt8168 \
    $(LOCAL_PATH)/etc/ueventd.rc:vendor/ueventd.rc \
    $(LOCAL_PATH)/TouchPanel/Wacom_I2C_AES.idc:vendor/usr/idc/Wacom_I2C_AES.idc \
    $(LOCAL_PATH)/TouchPanel/Wacom_I2C_Digitizer.idc:vendor/usr/idc/Wacom_I2C_Digitizer.idc \
    $(LOCAL_PATH)/TouchPanel/Wacom_I2C_TOUCH.idc:vendor/usr/idc/Wacom_I2C_TOUCH.idc \


WITH_DEXPREOPT := true
USE_DEX2OAT_DEBUG := false
BOARD_SUPPRESS_SECURE_ERASE := true
DISABLE_ASHMEM_TRACKING := true
BOARD_NO_SECURE_DISCARD := true
TARGET_NO_SENSOR_PERMISSION_CHECK := true
TARGET_REQUIRES_SYNCHRONOUS_SETSURFACE := true
ARCH_ARM_HAVE_TLS_REGISTER := true
TARGET_CPU_MEMCPY_OPT_DISABLE := true
