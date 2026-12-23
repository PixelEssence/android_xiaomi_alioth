#
# Copyright (C) 2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# A/B
TARGET_IS_VAB := true

# Alioth uses the AW8697 legacy input-effect ABI.
TARGET_USES_AW8697_VIBRATOR := true

# Inherit from sm8250-common
$(call inherit-product, device/xiaomi/sm8250-common/kona.mk)

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Audio configs
PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/audio/,$(TARGET_COPY_OUT_VENDOR)/etc)

# Boot animation
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Camera
PRODUCT_PACKAGES += \
    libpiex_shim

$(call inherit-product-if-exists, device/xiaomi/camera/miuicamera.mk)

# Health: device-local Android polarity conversion; QTI kernel ABI is unchanged.
PRODUCT_PACKAGES := $(filter-out android.hardware.health-service.qti \
    android.hardware.health-service.qti_recovery,$(PRODUCT_PACKAGES))

PRODUCT_PACKAGES += \
    android.hardware.health-service.alioth \
    android.hardware.health-service.alioth_recovery

# Init
$(call soong_config_set,xiaomi_kona,variant_lib,//$(LOCAL_PATH):libvariant_xiaomi_alioth)

# Miui Camera STLicense
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/camera/st_license.lic:$(TARGET_COPY_OUT_VENDOR)/etc/camera/st_license.lic

# Overlays
PRODUCT_PACKAGES += \
    ApertureOverlayDevice \
    FrameworkResOverlayDevice \
    FrameworkResOverlayDeviceHaptics \
    LineageDialerOverlayDevice \
    LineageSettingsOverlayDevice \
    LineageSystemUIOverlayDevice \
    SettingsOverlayDevice \
    SystemUIOverlayDevice

# RRO Overlays
PRODUCT_PACKAGES += \
    SettingsOverlayM2012K11AC \
    SettingsOverlayM2012K11AG \
    SettingsOverlayM2012K11AI \
    SettingsProviderM2012K11AC \
    SettingsProviderM2012K11AG \
    SettingsProviderM2012K11AI \
    WifiOverlayM2012K11AC \
    WifiOverlayM2012K11AG \
    WifiOverlayM2012K11AI

# PocketMode
PRODUCT_PACKAGES += \
    PocketMode

# Shipping API level
PRODUCT_SHIPPING_API_LEVEL := 30

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit from vendor blobs
$(call inherit-product, vendor/xiaomi/alioth/alioth-vendor.mk)
