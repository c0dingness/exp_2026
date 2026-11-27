#!/bin/bash

set -euo pipefail

cd "${OMP_COMPOSE_DIR}" || { echo "Cannot cd to ${OMP_COMPOSE_DIR}"; exit 1; }

if ! podman-compose ps | grep -q "omp.*Up"; then
    echo "Container is not running."
    exit 0
fi

podman-compose down
echo $?
