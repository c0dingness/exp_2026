# omp-containerized

## Scope

```text
Target OS: debian 13
Container engine: podman
Coding agent: Oh My Pi
```

## Steps to success

### Install podman

```bash
sudo apt update || { echo "update failed"; exit 1; }
sudo apt install -y podman podman-compose uidmap slirp4netns || { echo "podman installation failed"; exit 1; }
```

### Install container

```bash
./installer/install.sh web
```

### Use

Run with default project:

```bash
omp-web-up.sh default
```

List available projects:

```bash
omp-web-list.sh
```

Down conatiners:

```bash
omp-web-down.sh
```

## Resulting structure

`xxx -- build (web or code or something else)`

```text
~/omp-xxx/compose/        -- podman files (not accessed by omp)
├── compose.yaml          -- compose file
├── Dockerfile            -- build file
├── squid.conf            -- egress proxy config
└── omp.env               -- api keys env vars

~/omp-xxx/ro/             -- read only settings for omp (ro)
└── skills/               -- global skills (ro)
    └── <skill_name>   

~/omp-xxx/config/         -- omp config dir (rw)

~/omp-xxx/share/          -- omp working dir with projects (rw)

~/bin/                    -- user's dir for scripts (+x and mentioned in $PATH)
├── omp-xxx-up.sh prj     -- up xxx container and omp prj in it
├── omp-xxx-down.sh       -- down xxx container
```

