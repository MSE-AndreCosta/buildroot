#!/bin/sh

set -e

BOARD_DIR="$(dirname "$0")"

"${HOST_DIR}/bin/mkimage" -A arm -O linux -T script -d ${BOARD_DIR}/boot.cmd ${BINARIES_DIR}/rpi-firmware/boot.scr
