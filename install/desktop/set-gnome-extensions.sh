#!/bin/bash

sudo apt install -y gnome-shell-extension-manager pipx
pipx install gnome-extensions-cli --system-site-packages

# Turn off default Ubuntu extensions
gnome-extensions disable tiling-assistant@ubuntu.com
gnome-extensions disable ding@rastersoft.com

gum confirm "To install Gnome extensions, you need to accept some confirmations. Ready?"

gext install tactile@lundal.io
gext install just-perfection-desktop@just-perfection
gext install blur-my-shell@aunetx
gext install space-bar@luchrioh
gext install undecorate@sun.wxg@gmail.com
gext install tophat@fflewddur.github.io
gext install AlphabeticalAppGrid@stuarthayhurst
gext install gsconnect@andyholmes.github.io
gext install appindicatorsupport@rgcjonas.gmail.com
gext install Vitals@CoreCoding.com
gext install app-hider@lynith.dev

sudo cp ~/.local/share/gnome-shell/extensions/tactile@lundal.io/schemas/org.gnome.shell.extensions.tactile.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/just-perfection-desktop\@just-perfection/schemas/org.gnome.shell.extensions.just-perfection.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/blur-my-shell\@aunetx/schemas/org.gnome.shell.extensions.blur-my-shell.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/space-bar\@luchrioh/schemas/org.gnome.shell.extensions.space-bar.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/tophat@fflewddur.github.io/schemas/org.gnome.shell.extensions.tophat.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/AlphabeticalAppGrid\@stuarthayhurst/schemas/org.gnome.shell.extensions.AlphabeticalAppGrid.gschema.xml /usr/share/glib-2.0/schemas/
sudo cp ~/.local/share/gnome-shell/extensions/Vitals@CoreCoding.com/schemas/com.corecoding.Vitals.gschema.xml /usr/share/glib-2.0/schemas/
sudo glib-compile-schemas /usr/share/glib-2.0/schemas/

gsettings set org.gnome.shell.extensions.tactile grid-cols 4
gsettings set org.gnome.shell.extensions.tactile grid-rows 3
gsettings set org.gnome.shell.extensions.tactile col-0 1
gsettings set org.gnome.shell.extensions.tactile col-1 2
gsettings set org.gnome.shell.extensions.tactile col-2 1
gsettings set org.gnome.shell.extensions.tactile col-3 1
gsettings set org.gnome.shell.extensions.tactile col-4 0
gsettings set org.gnome.shell.extensions.tactile col-5 0
gsettings set org.gnome.shell.extensions.tactile col-6 0
gsettings set org.gnome.shell.extensions.tactile row-0 1
gsettings set org.gnome.shell.extensions.tactile row-1 1
gsettings set org.gnome.shell.extensions.tactile row-2 1
gsettings set org.gnome.shell.extensions.tactile row-3 0
gsettings set org.gnome.shell.extensions.tactile row-4 0
gsettings set org.gnome.shell.extensions.tactile gap-size 10
gsettings set org.gnome.shell.extensions.tactile border-size 1
gsettings set org.gnome.shell.extensions.tactile background-color 'rgba(128,128,255,0.1)'
gsettings set org.gnome.shell.extensions.tactile border-color 'rgba(128,128,255,0.5)'
gsettings set org.gnome.shell.extensions.tactile text-color 'rgba(128,128,255,1.0)'
gsettings set org.gnome.shell.extensions.tactile text-size 48
gsettings set org.gnome.shell.extensions.tactile show-tiles '<Super>t'
gsettings set org.gnome.shell.extensions.tactile show-settings '<Super><Shift>t'
gsettings set org.gnome.shell.extensions.tactile maximize true
gsettings set org.gnome.shell.extensions.tactile hide-tiles "['Escape']"
gsettings set org.gnome.shell.extensions.tactile next-monitor "['space']"
gsettings set org.gnome.shell.extensions.tactile prev-monitor "['<Shift>space']"
gsettings set org.gnome.shell.extensions.tactile monitor-0-layout 1
gsettings set org.gnome.shell.extensions.tactile monitor-1-layout 1
gsettings set org.gnome.shell.extensions.tactile monitor-2-layout 1
gsettings set org.gnome.shell.extensions.tactile monitor-3-layout 1
gsettings set org.gnome.shell.extensions.tactile monitor-4-layout 1
gsettings set org.gnome.shell.extensions.tactile monitor-5-layout 1

gsettings set org.gnome.shell.extensions.tactile layout-1 "['1']"
gsettings set org.gnome.shell.extensions.tactile tile-0-0 "['q']"
gsettings set org.gnome.shell.extensions.tactile tile-0-1 "['w']"
gsettings set org.gnome.shell.extensions.tactile tile-0-2 "['e']"
gsettings set org.gnome.shell.extensions.tactile tile-1-0 "['a']"
gsettings set org.gnome.shell.extensions.tactile tile-1-1 "['s']"
gsettings set org.gnome.shell.extensions.tactile tile-1-2 "['d']"
gsettings set org.gnome.shell.extensions.tactile tile-2-0 "['z']"
gsettings set org.gnome.shell.extensions.tactile tile-2-1 "['x']"
gsettings set org.gnome.shell.extensions.tactile tile-2-2 "['c']"
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

gsettings set org.gnome.shell.extensions.tactile layout-2 "['2']"
gsettings set org.gnome.shell.extensions.tactile layout-2-col-0 1
gsettings set org.gnome.shell.extensions.tactile layout-2-col-1 1
gsettings set org.gnome.shell.extensions.tactile layout-2-col-2 1
gsettings set org.gnome.shell.extensions.tactile layout-2-col-3 1
gsettings set org.gnome.shell.extensions.tactile layout-2-col-4 0
gsettings set org.gnome.shell.extensions.tactile layout-2-col-5 0
gsettings set org.gnome.shell.extensions.tactile layout-2-col-6 0
gsettings set org.gnome.shell.extensions.tactile layout-2-row-0 1
gsettings set org.gnome.shell.extensions.tactile layout-2-row-1 1
gsettings set org.gnome.shell.extensions.tactile layout-2-row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-2-row-3 0
gsettings set org.gnome.shell.extensions.tactile layout-2-row-4 0
gsettings set org.gnome.shell.extensions.tactile tile-0-0 "['r']"
gsettings set org.gnome.shell.extensions.tactile tile-0-1 "['f']"
gsettings set org.gnome.shell.extensions.tactile tile-0-2 "['v']"
gsettings set org.gnome.shell.extensions.tactile tile-1-0 "['t']"
gsettings set org.gnome.shell.extensions.tactile tile-1-1 "['g']"
gsettings set org.gnome.shell.extensions.tactile tile-1-2 "['b']"
gsettings set org.gnome.shell.extensions.tactile tile-2-0 "['y']"
gsettings set org.gnome.shell.extensions.tactile tile-2-1 "['h']"
gsettings set org.gnome.shell.extensions.tactile tile-2-2 "['n']"
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

gsettings set org.gnome.shell.extensions.tactile layout-3 "['3']"
gsettings set org.gnome.shell.extensions.tactile layout-3-col-0 1
gsettings set org.gnome.shell.extensions.tactile layout-3-col-1 1
gsettings set org.gnome.shell.extensions.tactile layout-3-col-2 1
gsettings set org.gnome.shell.extensions.tactile layout-3-col-3 1
gsettings set org.gnome.shell.extensions.tactile layout-3-col-4 0
gsettings set org.gnome.shell.extensions.tactile layout-3-col-5 0
gsettings set org.gnome.shell.extensions.tactile layout-3-col-6 0
gsettings set org.gnome.shell.extensions.tactile layout-3-row-0 1
gsettings set org.gnome.shell.extensions.tactile layout-3-row-1 1
gsettings set org.gnome.shell.extensions.tactile layout-3-row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-3-row-3 0
gsettings set org.gnome.shell.extensions.tactile layout-3-row-4 0
gsettings set org.gnome.shell.extensions.tactile tile-0-0 "['u']"
gsettings set org.gnome.shell.extensions.tactile tile-0-1 "['j']"
gsettings set org.gnome.shell.extensions.tactile tile-0-2 "['m']"
gsettings set org.gnome.shell.extensions.tactile tile-1-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

gsettings set org.gnome.shell.extensions.tactile layout-4 "['4']"
gsettings set org.gnome.shell.extensions.tactile layout-4-col-0 1
gsettings set org.gnome.shell.extensions.tactile layout-4-col-1 1
gsettings set org.gnome.shell.extensions.tactile layout-4-col-2 1
gsettings set org.gnome.shell.extensions.tactile layout-4-col-3 1
gsettings set org.gnome.shell.extensions.tactile layout-4-col-4 0
gsettings set org.gnome.shell.extensions.tactile layout-4-col-5 0
gsettings set org.gnome.shell.extensions.tactile layout-4-col-6 0
gsettings set org.gnome.shell.extensions.tactile layout-4-row-0 1
gsettings set org.gnome.shell.extensions.tactile layout-4-row-1 1
gsettings set org.gnome.shell.extensions.tactile layout-4-row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-4-row-3 0
gsettings set org.gnome.shell.extensions.tactile layout-4-row-4 0
gsettings set org.gnome.shell.extensions.tactile tile-0-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

gsettings set org.gnome.shell.extensions.tactile layout-5 "['5']"
gsettings set org.gnome.shell.extensions.tactile layout-5-col-0 1
gsettings set org.gnome.shell.extensions.tactile layout-5-col-1 1
gsettings set org.gnome.shell.extensions.tactile layout-5-col-2 1
gsettings set org.gnome.shell.extensions.tactile layout-5-col-3 1
gsettings set org.gnome.shell.extensions.tactile layout-5-col-4 0
gsettings set org.gnome.shell.extensions.tactile layout-5-col-5 0
gsettings set org.gnome.shell.extensions.tactile layout-5-col-6 0
gsettings set org.gnome.shell.extensions.tactile layout-5-row-0 1
gsettings set org.gnome.shell.extensions.tactile layout-5-row-1 1
gsettings set org.gnome.shell.extensions.tactile layout-5-row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-5-row-3 0
gsettings set org.gnome.shell.extensions.tactile layout-5-row-4 0
gsettings set org.gnome.shell.extensions.tactile tile-0-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

gsettings set org.gnome.shell.extensions.tactile layout-6 "['6']"
gsettings set org.gnome.shell.extensions.tactile layout-6-col-0 1
gsettings set org.gnome.shell.extensions.tactile layout-6-col-1 1
gsettings set org.gnome.shell.extensions.tactile layout-6-col-2 1
gsettings set org.gnome.shell.extensions.tactile layout-6-col-3 1
gsettings set org.gnome.shell.extensions.tactile layout-6-col-4 0
gsettings set org.gnome.shell.extensions.tactile layout-6-col-5 0
gsettings set org.gnome.shell.extensions.tactile layout-6-col-6 0
gsettings set org.gnome.shell.extensions.tactile layout-6-row-0 1
gsettings set org.gnome.shell.extensions.tactile layout-6-row-1 1
gsettings set org.gnome.shell.extensions.tactile layout-6-row-2 1
gsettings set org.gnome.shell.extensions.tactile layout-6-row-3 0
gsettings set org.gnome.shell.extensions.tactile layout-6-row-4 0
gsettings set org.gnome.shell.extensions.tactile tile-0-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-0-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-1-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-0 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-1 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-2 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-3 @as []
gsettings set org.gnome.shell.extensions.tactile tile-2-4 @as []

# Configure Just Perfection
gsettings set org.gnome.shell.extensions.just-perfection animation 2
gsettings set org.gnome.shell.extensions.just-perfection dash-app-running true
gsettings set org.gnome.shell.extensions.just-perfection workspace true
gsettings set org.gnome.shell.extensions.just-perfection workspace-popup false

# Configure Blur My Shell
gsettings set org.gnome.shell.extensions.blur-my-shell.appfolder blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.lockscreen blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.screenshot blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.window-list blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.panel blur false
gsettings set org.gnome.shell.extensions.blur-my-shell.overview blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.overview pipeline 'pipeline_default'
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock brightness 0.6
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock sigma 30
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock static-blur true
gsettings set org.gnome.shell.extensions.blur-my-shell.dash-to-dock style-dash-to-dock 0

# Configure Space Bar
gsettings set org.gnome.shell.extensions.space-bar.behavior smart-workspace-names false
gsettings set org.gnome.shell.extensions.space-bar.shortcuts enable-activate-workspace-shortcuts false
gsettings set org.gnome.shell.extensions.space-bar.shortcuts enable-move-to-workspace-shortcuts true
gsettings set org.gnome.shell.extensions.space-bar.shortcuts open-menu "@as []"

# Configure TopHat
gsettings set org.gnome.shell.extensions.tophat show-icons false
gsettings set org.gnome.shell.extensions.tophat show-cpu false
gsettings set org.gnome.shell.extensions.tophat show-disk false
gsettings set org.gnome.shell.extensions.tophat show-mem false
gsettings set org.gnome.shell.extensions.tophat show-fs false
gsettings set org.gnome.shell.extensions.tophat show-net true
gsettings set org.gnome.shell.extensions.tophat network-usage-unit 'bits'
gsettings set org.gnome.shell.extensions.tophat position-in-panel 'right'
gsettings set org.gnome.shell.extensions.tophat refresh-rate 'medium'
gsettings set org.gnome.shell.extensions.tophat use-system-accent true
gsettings set org.gnome.shell.extensions.tophat show-menu-actions true
gsettings set org.gnome.shell.extensions.tophat group-procs true
gsettings set org.gnome.shell.extensions.tophat cpu-display 'chart'
gsettings set org.gnome.shell.extensions.tophat mem-display 'chart'
gsettings set org.gnome.shell.extensions.tophat fs-display 'chart'

# Configure AlphabeticalAppGrid
gsettings set org.gnome.shell.extensions.alphabetical-app-grid folder-order-position 'end'
