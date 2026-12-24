#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Firmware
PRODUCT_PACKAGES += \
    firmware_ath10k_WCN3990_hw1.0_firmware-5.bin \
    linux_firmware_qcom-a530

ifeq ($(TARGET_USES_LINUX_FIRMWARE_WCN3990_BOARD_DATA),true)
PRODUCT_PACKAGES += \
    firmware_ath10k_WCN3990_hw1.0_board-2.bin
endif

# Graphics (Adreno 508/512: pre-Turnip, OpenGL ES 3.2 only)
TARGET_MESA_SUPPORTS_VULKAN := false

# Init
PRODUCT_PACKAGES += \
    init.mainline.qcom.sdm660.rc

# Media
ifeq ($(TARGET_MEDIA_C2_HAL),v4l2_codec2)
PRODUCT_COPY_FILES += \
    $(MAINLINE_QCOM_COMMON_SOC_PATH)/media/media_codecs_c2.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_c2.xml

# The apps allocate the input buffers of secure decoders, through the system variant.
PRODUCT_PACKAGES += \
    libc2plugin_store

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.v4l2_codec2.decode_concurrent_instances=4 \
    ro.vendor.v4l2_codec2.decoder.small_input_buffers=true \
    ro.vendor.v4l2_codec2.decoder.supported.h263=true \
    ro.vendor.v4l2_codec2.decoder.supported.h264=true \
    ro.vendor.v4l2_codec2.decoder.supported.h264.secure=true \
    ro.vendor.v4l2_codec2.decoder.supported.hevc=true \
    ro.vendor.v4l2_codec2.decoder.supported.hevc.secure=true \
    ro.vendor.v4l2_codec2.decoder.supported.mpeg2=true \
    ro.vendor.v4l2_codec2.decoder.supported.mpeg4=true \
    ro.vendor.v4l2_codec2.decoder.supported.vp8=true \
    ro.vendor.v4l2_codec2.decoder.supported.vp9=true \
    ro.vendor.v4l2_codec2.decoder.supported.vp9.secure=true \
    ro.vendor.v4l2_codec2.decoder.vp9_profile0_only=true \
    ro.vendor.v4l2_codec2.encode_concurrent_instances=4 \
    ro.vendor.v4l2_codec2.encoder.output_mmap=true \
    ro.vendor.v4l2_codec2.encoder.supported.h263=true \
    ro.vendor.v4l2_codec2.encoder.supported.h264=true \
    ro.vendor.v4l2_codec2.encoder.supported.hevc=true \
    ro.vendor.v4l2_codec2.encoder.supported.mpeg4=true \
    ro.vendor.v4l2_codec2.encoder.supported.vp8=true

PRODUCT_VENDOR_PROPERTIES += \
    debug.stagefright.c2-poolmask=0xf50000

TARGET_V4L2_CODEC2_USE_EXAMPLE_CONFIGURATION := false
endif # TARGET_MEDIA_C2_HAL

# Modem
PRODUCT_PACKAGES += \
    diag-router \
    diag-router.rc \
    pd-mapper \
    pd-mapper.rc \
    rmtfs \
    rmtfs.rc \
    tqftpserv \
    tqftpserv.rc

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.qcom.soc.enable_modem_services=1

# QRTR
PRODUCT_PACKAGES += \
    qrtr-cfg
