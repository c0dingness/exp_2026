#!/bin/bash

# Structure:
#
# ~/omp-compose/
# ├── compose.yaml       -- compose file
# ├── squid.conf         -- egress proxy config
# ├── omp.env            -- api keys env vars
# ├── omp/
# │  └── Dockerfile      -- build file
# └── skills/            -- global skills (ro)
#     └── <skill_name>
#
# ~/omp-config/          -- omp config dir
#
# ~/omp-share/           -- omp working dir
#


set -euo pipefail

sudo apt update || { echo "update failed"; exit 1; }
sudo apt install -y podman podman-compose uidmap slirp4netns || { echo "podman installation failed"; exit 1; }

OMP_COMPOSE_DIR="${HOME}/omp-compose"
OMP_CONFIG_DIR="${HOME}/omp-config"
OMP_SHARE_DIR="${HOME}/omp-share"
USER_ID=$(id -u)
PROXY_PORT=3128

mkdir -p "${OMP_COMPOSE_DIR}/omp"
mkdir -p "${OMP_COMPOSE_DIR}/skills"
mkdir -p "${OMP_CONFIG_DIR}"
mkdir -p "${OMP_SHARE_DIR}"

touch "${OMP_COMPOSE_DIR}/omp.env"
chmod 600 "${OMP_COMPOSE_DIR}/omp.env"

# dockerfile
tee "${OMP_COMPOSE_DIR}/omp/Dockerfile" << EOF
FROM debian:trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u ${USER_ID} agent
USER agent
WORKDIR /home/agent

RUN curl -fsSL https://omp.sh/install | sh
ENV PATH="/home/agent/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
ENTRYPOINT ["omp"]
EOF

# egress proxy config
tee "${OMP_COMPOSE_DIR}/squid.conf" << EOF
http_port ${PROXY_PORT}

acl allowed_apis dstdomain .plusvibeapi.ru
acl allowed_domains dstdomain omp.sh registry.npmjs.org github.com objects.githubusercontent.com api.github.com .pypi.org .pythonhosted.org gitlab.com docs.python.org
acl allowed_search dstdomain duckduckgo.com html.duckduckgo.com
acl SSL_ports port 443
acl Safe_ports port 80 443
acl bad_ips dst 10.0.0.0/8 172.16.0.0/12 192.168.0.0/16 169.254.0.0/16 127.0.0.0/8
acl CONNECT method CONNECT

# Access rules (first match wins)
http_access deny !Safe_ports
http_access deny CONNECT !SSL_ports
http_access deny bad_ips
http_access allow CONNECT allowed_apis
http_access allow CONNECT allowed_domains
http_access allow CONNECT allowed_search
http_access deny all

# Privacy and hygiene
forwarded_for delete
via off
request_header_access X-Forwarded-For deny all
request_header_access Authorization allow all
cache deny all

# Logging for audit
access_log stdio:/dev/stdout
EOF

# compose
tee "${OMP_COMPOSE_DIR}/compose.yaml" << EOF
x-podman:
  in_pod: false
services:
  egress-proxy:
    image: docker.io/ubuntu/squid:latest
    userns_mode: "keep-id:uid=${USER_ID},gid=${USER_ID}"
    mem_reservation: "512MB"
    mem_limit: "512MB"
    cpus: '1'
    volumes:
      - ./squid.conf:/etc/squid/squid.conf:ro
    networks:
      agent-internal:
        aliases:
          - egress-proxy
      outside: {}
    cap_drop: [ALL]
    cap_add: [CHOWN, SETUID, SETGID, DAC_OVERRIDE]
    security_opt: ["no-new-privileges:true"]
    stop_signal: SIGTERM
    stop_grace_period: 20s
    init: true
    restart: unless-stopped
  omp:
    build: ./omp
    depends_on: [egress-proxy]
    userns_mode: "keep-id:uid=${USER_ID},gid=${USER_ID}"
    mem_reservation: "4G"
    mem_limit: "4G"
    cpus: '2'
    env_file: ./omp.env
    environment:
      HTTPS_PROXY: http://egress-proxy:3128
      HTTP_PROXY: http://egress-proxy:3128
      NO_PROXY: localhost,127.0.0.1
    read_only: true
    tmpfs:
      - /tmp:rw,noexec,nosuid,nodev,size=256m
    volumes:
      - ${OMP_SHARE_DIR}:/home/agent/share
      - ${OMP_CONFIG_DIR}:/home/agent/.omp
      - ${OMP_COMPOSE_DIR}/skills:/home/agent/.omp/agent/skills:ro
    networks:
      agent-internal:
        aliases:
          - omp
    working_dir: /home/agent/share
    cap_drop: [ALL]
    security_opt: ["no-new-privileges:true"]
    stdin_open: true
    tty: true
    stop_signal: SIGTERM
    stop_grace_period: 20s
    init: true
    restart: unless-stopped

networks:
  agent-internal:
    internal: true
  outside:
EOF
