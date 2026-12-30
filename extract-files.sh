#!/usr/bin/env bash
set -e

export DEVICE=sm8350-common
export DEVICE_COMMON=sm8350-common
export VENDOR=xiaomi

INITIAL_COPYRIGHT_YEAR=2021

# Load extract_utils and do some sanity checks
MY_DIR="${BASH_SOURCE%/*}"
if [[ ! -d "${MY_DIR}" ]]; then MY_DIR="${PWD}"; fi

ANDROID_ROOT="${MY_DIR}/../../.."
if [[ ! -d "${ANDROID_ROOT}/vendor/lineage" ]]; then
    ANDROID_ROOT="${ANDROID_BUILD_TOP:-}"
fi

HELPER="${ANDROID_ROOT}/vendor/lineage/build/tools/extract_utils.sh"
if [[ ! -f "${HELPER}" ]]; then
    echo "Unable to find helper script at ${HELPER}"
    echo "Run this inside a LineageOS source tree with vendor/lineage synced."
    exit 1
fi
source "${HELPER}"

# Default to ~/vili-dump/mnt if no SRC path is passed
SRC="${1:-${HOME}/vili-dump/mnt}"
shift 2>/dev/null || true

ONLY_COMMON=
KANG=
CLEAN_VENDOR=true

while [ "${#}" -gt 0 ]; do
    case "${1}" in
        --only-common )
            ONLY_COMMON=true
            ;;
        -k | --kang )
            KANG="--kang"
            ;;
        -s | --section )
            SECTION="${2}"; shift
            CLEAN_VENDOR=false
            ;;
        * )
            SRC="${1}"
            ;;
    esac
    shift
done

if [ -z "${SRC}" ]; then
    echo "Path to system dump cannot be empty"
    exit 1
fi

# Initialize the helper for common
setup_vendor "${DEVICE_COMMON}" "${VENDOR}" "${ANDROID_ROOT}" true "${CLEAN_VENDOR}"

extract "${MY_DIR}/proprietary-files.txt" "${SRC}" "${KANG}" --section "${SECTION}"

if [ -z "${ONLY_COMMON}" ] && [ "${MY_DIR}" != "${ANDROID_ROOT}/device/${VENDOR}/${DEVICE_COMMON}" ]; then
    "${MY_DIR}/../../${VENDOR}/vili/extract-files.sh" "${SRC}" "${KANG}" --section "${SECTION}"
fi

"${MY_DIR}/setup-makefiles.sh"
