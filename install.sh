#!/usr/bin/env bash
set -e

mkdir -p "$HOME/.local/bin"
curl -fsSL https://raw.githubusercontent.com/AdityaJainDXB/hn-tty/main/hn -o "$HOME/.local/bin/hn"
chmod +x "$HOME/.local/bin/hn"

echo "Installed hn to $HOME/.local/bin/hn"
for dep in curl jq; do
    if ! command -v "$dep" &> /dev/null; then
        echo "Warning: $dep is not installed. hn may not work properly."
    fi
done
echo "Add $HOME/.local/bin to your PATH if it's not already there."