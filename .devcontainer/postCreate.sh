#!/usr/bin/env bash
set -euo pipefail
sudo apt-get update
sudo apt-get -y --no-install-recommends install sl
if ! grep -qF 'export PATH="$PATH:/usr/games"' "$HOME/.bashrc"; then
  printf '%s\n' 'export PATH="$PATH:/usr/games"' >> "$HOME/.bashrc"
fi
