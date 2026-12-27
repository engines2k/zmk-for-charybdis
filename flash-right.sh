#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

TARGET=/run/media/zeke/DXNICEBOOT

if [ ! -d "$TARGET" ]; then
  echo "Flash target not found: $TARGET (is the keyboard in bootloader mode?)" >&2
  exit 1
fi

cp ./build/right/zephyr/zmk.uf2 "$TARGET"
sync
