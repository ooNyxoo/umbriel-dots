#!/usr/bin/env bash
# Installs the serpantinum-audio daemon (the part that actually processes sound) into ~/.local/bin.
set -euo pipefail
ver=0.4.2
arch=$(uname -m)
file="serpantinum-audio-$ver-$arch-linux.tar.gz"
url="https://github.com/ilyamiro/serpantinum-audio/releases/download/v$ver"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
curl -fsSLO "$url/$file"
curl -fsSLO "$url/SHA256SUMS"
grep -F " $file" SHA256SUMS | sha256sum -c -
tar -xzf "$file"
install -Dm755 usr/bin/serpantinum-audio "$HOME/.local/bin/serpantinum-audio"
"$HOME/.local/bin/serpantinum-audio" version
