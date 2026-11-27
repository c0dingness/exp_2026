escape_sed() { printf '%s' "$1" | sed -e 's/[&|\\]/\\&/g'; }

sed -e "s/\${OMP_UID}/${OMP_UID}/g" \
    "${PROFILE_DIR}/Dockerfile" > "${OMP_COMPOSE_DIR}/Dockerfile"
echo "File overwritten: ${OMP_COMPOSE_DIR}/Dockerfile"

sed -e "s|\${OMP_UID}|$(escape_sed "$OMP_UID")|g" \
    -e "s|\${OMP_GID}|$(escape_sed "$OMP_GID")|g" \
    -e "s|\${PROXY_PORT}|$(escape_sed "$PROXY_PORT")|g" \
    -e "s|\${OMP_COMPOSE_DIR}|$(escape_sed "${OMP_COMPOSE_DIR}")|g" \
    -e "s|\${OMP_CONFIG_DIR}|$(escape_sed "${OMP_CONFIG_DIR}")|g" \
    -e "s|\${OMP_SHARE_DIR}|$(escape_sed "${OMP_SHARE_DIR}")|g" \
    -e "s|\${OMP_RO_DIR}|$(escape_sed "${OMP_RO_DIR}")|g" \
    -e "s|\${PROFILE}|$(escape_sed "${PROFILE}")|g" \
    "${PROFILE_DIR}/compose.yaml" > "${OMP_COMPOSE_DIR}/compose.yaml"
echo "File overwritten: ${OMP_COMPOSE_DIR}/compose.yaml"

sed -e "s/\${PROXY_PORT}/${PROXY_PORT}/g" \
    "${PROFILE_DIR}/squid.conf" > "${OMP_COMPOSE_DIR}/squid.conf"
echo "File overwritten: ${OMP_COMPOSE_DIR}/squid.conf"
