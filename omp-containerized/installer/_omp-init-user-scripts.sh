escape_sed() { printf '%s' "$1" | sed -e 's/[&|\\]/\\&/g'; }

DOWN_SCRIPT_FILE="${USER_SCRIPTS_DIR}/omp-${PROFILE}-down.sh"
sed \
    -e "s|\${OMP_COMPOSE_DIR}|$(escape_sed "${OMP_COMPOSE_DIR}")|g" \
    "${SCRIPTS_DIR}/omp-down.sh" > "${DOWN_SCRIPT_FILE}"
chmod 700 "${DOWN_SCRIPT_FILE}"
echo "File overwritten: ${DOWN_SCRIPT_FILE}"

UP_SCRIPT_FILE="${USER_SCRIPTS_DIR}/omp-${PROFILE}-up.sh"
sed \
    -e "s|\${OMP_COMPOSE_DIR}|$(escape_sed "${OMP_COMPOSE_DIR}")|g" \
    -e "s|\${OMP_SHARE_DIR}|$(escape_sed "${OMP_SHARE_DIR}")|g" \
    -e "s|\${PROFILE}|$(escape_sed "${PROFILE}")|g" \
    "${SCRIPTS_DIR}/omp-up.sh" > "${UP_SCRIPT_FILE}"
chmod 700 "${UP_SCRIPT_FILE}"
echo "File overwritten: ${UP_SCRIPT_FILE}"


