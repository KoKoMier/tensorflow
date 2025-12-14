# Settings for Allwinner H3 (Cortex-A7) with OpenWrt toolchain.
ifeq ($(TARGET),h3)
  TARGET_ARCH := armv7l

  # OpenWrt musl toolchain prefix
  TARGET_TOOLCHAIN_PREFIX := arm-openwrt-linux-

  CXXFLAGS += \
    -mcpu=cortex-a7 \
    -mfpu=neon-vfpv4 \
    -mfloat-abi=softfp \
    -funsafe-math-optimizations \
    -ftree-vectorize \
    -fPIC \
    -DTFLITE_DISABLE_MEMORY_INFO

  CFLAGS += \
    -mcpu=cortex-a7 \
    -mfpu=neon-vfpv4 \
    -mfloat-abi=softfp \
    -funsafe-math-optimizations \
    -ftree-vectorize \
    -fPIC \
    -DTFLITE_DISABLE_MEMORY_INFO

  LDFLAGS := \
    -mcpu=cortex-a7 \
    -mfpu=neon-vfpv4 \
    -mfloat-abi=softfp \
    -Wl,--no-export-dynamic \
    -Wl,--exclude-libs,ALL \
    -Wl,--gc-sections \
    -Wl,--as-needed

  BUILD_WITH_RUY := true

  LIBS := \
    -latomic \
    -lstdc++ \
    -lpthread \
    -lm \
    -ldl

endif

