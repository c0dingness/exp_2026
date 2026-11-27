#!/bin/bash

set -euo pipefail

PROJECT_NAME="${1:-}"
AGENT_SHARE_DIR="/home/agent/share"
PROJECT_PATH="${AGENT_SHARE_DIR}/${PROJECT_NAME}"

if [ -z "${PROJECT_NAME}" ]; then
    echo "Usage: omp.sh <project-name>"
    echo "Available projects:"
    ls -1 "${OMP_SHARE_DIR}" || { echo "Cannot ls ${OMP_SHARE_DIR}"; exit 1; }
    exit 1
fi

cd "${OMP_COMPOSE_DIR}" || { echo "Cannot cd to ${OMP_COMPOSE_DIR}"; exit 1; }

if ! podman-compose ps | grep -q "omp-${PROFILE}.*Up"; then
    echo "Container is not running. Starting it..."
    podman-compose up -d
fi

if ! podman-compose exec omp test -d "${PROJECT_PATH}"; then
    echo "Error: directory ${PROJECT_PATH} does not exist inside the container."
    echo "Available projects:"
    podman-compose exec omp ls -1 "${AGENT_SHARE_DIR}"
    exit 1
fi

podman-compose exec -w "${PROJECT_PATH}" omp omp
