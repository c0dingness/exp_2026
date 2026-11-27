make_dir_structure() {
  mkdir -p "${OMP_DIR}"

  mkdir -p "${OMP_COMPOSE_DIR}"
  chown -R "${OMP_UID}":"${OMP_GID}" "${OMP_COMPOSE_DIR}"
  chmod -R 700 "${OMP_COMPOSE_DIR}"

  if [ ! -d "${OMP_RO_DIR}" ]; then
    mkdir -p "${OMP_CONFIG_DIR}"
    mkdir -p "${OMP_CONFIG_DIR}/agent"
    chown -R "${OMP_UID}":"${OMP_GID}" "${OMP_CONFIG_DIR}"
    chmod -R 700 "${OMP_CONFIG_DIR}"
  fi

  mkdir -p "${OMP_SHARE_DIR}"
  chown -R "${OMP_UID}":"${OMP_GID}" "${OMP_SHARE_DIR}"
  chmod -R 755 "${OMP_SHARE_DIR}"

  mkdir -p "${OMP_RO_DIR}"
  chown -R "${OMP_UID}":"${OMP_GID}" "${OMP_RO_DIR}"
  chmod -R 700 "${OMP_RO_DIR}"
}

touch_env_file() {
  touch "${OMP_COMPOSE_DIR}/omp.env"
  chmod 600 "${OMP_COMPOSE_DIR}/omp.env"
  chown "${OMP_UID}":"${OMP_GID}" "${OMP_COMPOSE_DIR}/omp.env"
}

make_dir_structure
touch_env_file

