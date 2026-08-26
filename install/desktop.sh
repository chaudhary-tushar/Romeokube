#!/bin/bash
# install/desktop.sh - Desktop installer pipeline
#
# HOW TO ADD NEW DESKTOP APPS:
#
# ALWAYS INSTALLED (no prompt):
#   1. Create install/desktop/app-<name>.sh
#   2. File auto-runs via `source "$installer"` in glob order.
#
# OPTIONAL (prompted via gum):
#   1. Create install/desktop/optional/app-<name>.sh
#   2. The loop iterates 'optional/' and prompts for each.
#
# FIRST-RUN OPTIONAL APPS (shown in gum menu before install starts):
#   1. Add app name to OPTIONAL_APPS array in install/first-run-choices.sh
#   2. Put the installer in install/desktop/optional/app-<name>.sh
#   3. Create corresponding uninstaller at uninstall/app-<name>.sh
#
# POST-INSTALL MENU:
#   1. Add label to CHOICES array in bin/romeokube-sub/install.sh
#   2. Add case statement mapping to the installer script path

set -euo pipefail

# Run desktop installers
for installer in ~/.local/share/Romeokub/install/desktop/*.sh; do source "$installer"; done

# Logout to pickup changes
gum confirm "Ready to reboot for all settings to take effect?" && sudo reboot
