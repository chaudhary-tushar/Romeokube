#!/bin/bash

set -euo pipefail

# Needed for all installers
sudo apt update -y
sudo apt upgrade -y
sudo apt install -y curl git unzip
echo "curl,git,unzip" >> "$ROMEOKUB_ROLLBACK_LOG"

# Run terminal installers
for installer in ~/.local/share/Romeokub/install/terminal/*.sh; do source "$installer"; done
