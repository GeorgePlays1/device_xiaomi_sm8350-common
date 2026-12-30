#!/usr/bin/env bash
set -e

export DEVICE=sm8350-common
export DEVICE_COMMON=sm8350-common
export VENDOR=xiaomi

export INITIAL_COPYRIGHT_YEAR=2021

MY_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "${MY_DIR}" ]]; then MY_DIR="${PWD}"; fi

ANDROID_ROOT="${MY_DIR}/../../.."
if [[ ! -d "${ANDROID_ROOT}/vendor/lineage" ]]; then
    ANDROID_ROOT="${ANDROID_BUILD_TOP:-}"
fi

HELPER="${ANDROID_ROOT}/vendor/lineage/build/tools/extract_utils.sh"
if [[ ! -f "${HELPER}" ]]; then
    echo "Unable to find helper script at ${HELPER}"
    exit 1
fi
source "${HELPER}"

# Initialize the helper for common
setup_vendor "${DEVICE_COMMON}" "${VENDOR}" "${ANDROID_ROOT}" true

# Warning headers and guards
write_headers "arm64"

# The standard blobs
write_makefiles "${MY_DIR}/proprietary-files.txt" true

# Finish
write_footers

if [ -f "${MY_DIR}/../../${VENDOR}/vili/setup-makefiles.sh" ]; then
    "${MY_DIR}/../../${VENDOR}/vili/setup-makefiles.sh"
fi
