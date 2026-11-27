#!/bin/bash

set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
    echo "Do not run as root"
    exit 1
fi

PROFILE="${1:-}"

if [ -z "${PROFILE}" ]; then
    echo "Must provide PROFILE argument"
    exit 1
fi

if [[ ! "${PROFILE}" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    echo "Invalid PROFILE: must match [a-zA-Z0-9_-]+"
    exit 1
fi

PROFILE_DIR="$(dirname "$0")/profiles/${PROFILE}"

if [ ! -d "${PROFILE_DIR}" ]; then
    echo "Not found related directory: ${PROFILE_DIR}"
    exit 1
fi

SCRIPTS_DIR="$(dirname "$0")/scripts"

if [ ! -d "${SCRIPTS_DIR}" ]; then
    echo "Not found scripts directory: ${SCRIPTS_DIR}"
    exit 1
fi

. "$(dirname "$0")/_omp-common.sh"

if [ ! -d "${USER_SCRIPTS_DIR}" ]; then
    echo "Not found user scripts directory: ${USER_SCRIPTS_DIR}"
    exit 1
fi

. "$(dirname "$0")/_omp-make-dirs.sh"
. "$(dirname "$0")/_omp-init-container-files.sh"
. "$(dirname "$0")/_omp-init-user-scripts.sh"

cp -r "$(dirname "$0")/default" "${OMP_SHARE_DIR}/"
cp -r "${PROFILE_DIR}/skills/." "${OMP_RO_DIR}/skills"
cp -r "${PROFILE_DIR}/agent/." "${OMP_CONFIG_DIR}/agent"

echo Done.