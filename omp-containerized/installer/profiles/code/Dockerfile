FROM debian:trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git python3 && rm -rf /var/lib/apt/lists/*

RUN useradd -m -u ${OMP_UID} agent
USER agent
WORKDIR /home/agent

RUN curl -fsSL --ipv4 --speed-limit 10 --speed-time 3600 https://omp.sh/install | sh
RUN curl -fsSL --ipv4 --speed-limit 10 --speed-time 3600 https://astral.sh/uv/install.sh | sh

ENV PATH="/home/agent/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

CMD ["omp"]