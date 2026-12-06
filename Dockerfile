# Build environment matching the shipped PortMaster binary (Debian 11, clang 11, aarch64)
FROM debian:bullseye

# bullseye is EOL; packages live on archive.debian.org
RUN printf '%s\n' \
        'deb http://archive.debian.org/debian bullseye main' \
        'deb http://archive.debian.org/debian bullseye-updates main' \
        'deb http://archive.debian.org/debian-security bullseye-security main' \
        > /etc/apt/sources.list \
    && rm -f /etc/apt/sources.list.d/* \
    && apt-get -o Acquire::Check-Valid-Until=false update && apt-get install -y --no-install-recommends \
        build-essential clang cmake git ca-certificates \
        libsdl2-dev libopenal-dev libmpg123-dev libgl-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
