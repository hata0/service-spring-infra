#!/bin/sh
set -eu

download_iso() {
    url="$1"
    name="$2"
    dest="large-contents/iso/$name.iso"
    echo "Downloading $url → $dest"
    curl -L -o "$dest" "$url"
}

# Alpine ISO
download_iso "https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/x86_64/alpine-standard-3.23.3-x86_64.iso" "alpine-amd64"
download_iso "https://dl-cdn.alpinelinux.org/alpine/v3.23/releases/aarch64/alpine-standard-3.23.3-aarch64.iso" "alpine-arm64"

# Debian ISO
download_iso "https://cdimage.debian.org/debian-cd/current/amd64/iso-cd/debian-13.3.0-amd64-netinst.iso" "debian-amd64"
download_iso "https://cdimage.debian.org/debian-cd/current/arm64/iso-cd/debian-13.3.0-arm64-netinst.iso" "debian-arm64"
