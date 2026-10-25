#!/bin/sh

set -e

BOARD_DIR="$(dirname "$0")"

cp "${BOARD_DIR}/kernel.its" "${BINARIES_DIR}/"

cd "${BINARIES_DIR}" && "${HOST_DIR}/bin/mkimage" -f kernel.its rpi-firmware/kernel.itb
