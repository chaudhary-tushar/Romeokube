#!/bin/bash

# Gum is used for the Romeokub commands for tailoring Romeokub after the initial install
cd /tmp
wget -qO gum.deb "https://github.com/charmbracelet/gum/releases/download/v${GUM_VERSION}/gum_${GUM_VERSION}_amd64.deb"
sudo apt-get install -y --allow-downgrades ./gum.deb
rm gum.deb
cd -
