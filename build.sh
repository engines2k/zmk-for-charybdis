#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

export PATH="$PWD/.venv/bin:$PATH"
export ZEPHYR_SDK_INSTALL_DIR="$PWD/.zephyr-sdk-0.16.8"
export ZEPHYR_TOOLCHAIN_VARIANT=zephyr

west build -s zmk/app -d build/left -b nice_nano_v2 -- \
  -DSHIELD=charybdis_left -DZMK_CONFIG="$PWD/config"

west build -s zmk/app -d build/right -b nice_nano_v2 \
  -S studio-rpc-usb-uart -- \
  -DSHIELD=charybdis_right -DZMK_CONFIG="$PWD/config" \
  -DCONFIG_ZMK_STUDIO=y

west build -s zmk/app -d build/reset -b nice_nano_v2 -- \
  -DSHIELD=settings_reset -DZMK_CONFIG="$PWD/config"

ls -lh \
  build/left/zephyr/zmk.uf2 \
  build/right/zephyr/zmk.uf2 \
  build/reset/zephyr/zmk.uf2
