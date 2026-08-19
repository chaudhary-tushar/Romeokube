#!/bin/bash

set -euo pipefail

ROMEOKUB_ROLLBACK_LOG=$(mktemp /tmp/romeokub-rollback-XXXXXX)

cleanup() {
  local exit_code=$?
  if [ "$exit_code" -ne 0 ]; then
    echo "Romeokub installation failed with exit code $exit_code!"
    if [ -s "$ROMEOKUB_ROLLBACK_LOG" ]; then
      echo "Installed items:"
      cat "$ROMEOKUB_ROLLBACK_LOG"
      echo "You can retry by running: source ~/.local/share/Romeokub/install.sh"
    fi
  fi
  rm -f "$ROMEOKUB_ROLLBACK_LOG"
}
trap cleanup ERR EXIT

# Load central version file
source ~/.local/share/Romeokub/versions

# Check the distribution name and version and abort if incompatible
source ~/.local/share/Romeokub/install/check-version.sh

# Ask for app choices
echo "Get ready to make a few choices..."
source ~/.local/share/Romeokub/install/terminal/required/app-gum.sh >/dev/null
source ~/.local/share/Romeokub/install/first-run-choices.sh
source ~/.local/share/Romeokub/install/identification.sh

# Desktop software and tweaks will only be installed if we're running Gnome
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  # Ensure computer doesn't go to sleep or lock while installing
  gsettings set org.gnome.desktop.screensaver lock-enabled false
  gsettings set org.gnome.desktop.session idle-delay 0

  echo "Installing terminal and desktop tools..."

  # Install terminal tools
  source ~/.local/share/Romeokub/install/terminal.sh

  # Install desktop tools and tweaks
  source ~/.local/share/Romeokub/install/desktop.sh

  # Revert to normal idle and lock settings
  gsettings set org.gnome.desktop.screensaver lock-enabled true
  gsettings set org.gnome.desktop.session idle-delay 300
else
  echo "Only installing terminal tools..."
  source ~/.local/share/Romeokub/install/terminal.sh
fi
