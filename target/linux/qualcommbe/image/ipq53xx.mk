DTS_DIR := $(DTS_DIR)/qcom

define Device/cudy_ap11000
	$(call Device/FitImage)
	$(call Device/UbiFit)
	DEVICE_VENDOR := Cudy
	DEVICE_MODEL := AP11000
	DEVICE_DTS := ipq5332-cudy-ap11000
	DEVICE_DTS_CONFIG := config@mi01.6
	KERNEL_LOADADDR := 0x42000000
	SOC := ipq5332
	BLOCKSIZE := 128k
	PAGESIZE := 2048
	DEVICE_PACKAGES := kmod-ath12k ath12k-firmware-ipq5332 \
		ath12k-firmware-qcn9274 ipq-wifi-cudy_ap11000 kmod-sfp
endef
TARGET_DEVICES += cudy_ap11000
