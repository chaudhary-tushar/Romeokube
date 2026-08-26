# Romeokube QEMU Testing Checklist

This document provides step-by-step instructions and a verification checklist for testing the Romeokube installation on a disposable QEMU virtual machine. Use this every time you want to validate changes to the repo before running them on your real machine.

---

## Prerequisites

- **Host machine**: Linux with QEMU + KVM support (`ls /dev/kvm` should exist)
- **Ubuntu 24.04 Desktop ISO**: Download from https://releases.ubuntu.com/24.04/
- **At least 6GB RAM and 4 CPU cores** available for the VM
- **QEMU with GTK display** (`qemu-system-x86_64`)

---

## Step 1: Create the VM Disk Image

On your host machine, create a 30GB qcow2 disk image (copy-on-write, so it only uses actual disk space):

```bash
qemu-img create -f qcow2 ~/romeokube-test.qcow2 30G
```

---

## Step 2: Boot the Ubuntu 24.04 Installer

```bash
qemu-system-x86_64 \
  -enable-kvm \
  -m 6G \
  -smp 4 \
  -drive file=~/romeokube-test.qcow2,format=qcow2 \
  -cdrom ~/Downloads/ubuntu-24.04-desktop-amd64.iso \
  -boot d \
  -vga virtio \
  -display gtk
```

> **Tip**: Use `-snapshot` flag to prevent permanent writes during testing.
> Add `-net nic -net user,hostfwd=tcp::2222-:22` if you want SSH access from host.

Follow the Ubuntu UI installer normally:
- Language: English
- Keyboard: match your layout
- Installation type: **Erase disk and install Ubuntu** (it's a disposable VM)
- User: `tester` / password: `test`
- Check "Install third-party software"
- Wait for install to finish, then reboot

---

## Step 3: Boot the Installed VM

```bash
qemu-system-x86_64 \
  -enable-kvm \
  -m 6G \
  -smp 4 \
  -drive file=~/romeokube-test.qcow2,format=qcow2 \
  -vga virtio \
  -display gtk \
  -net nic \
  -net user
```

Log in with your test user.

---

## Step 4: Clone and Run Romeokube

Open a terminal inside the VM:

```bash
# Clone the repository
git clone https://github.com/chaudhary-tushar/Romeokube.git ~/Romeokube
cd ~/Romeokube

# Run the bootstrap installer
bash boot.sh
```

### Expected first-run prompts:
1. **"Install terminal tools?"** → Select **Yes** (press Enter to confirm)
2. **"Install desktop applications?"** → Select **Yes**
3. **"Select programming languages"** → Verify Python, Node.js, and Rust are pre-selected
4. **"Select databases"** → Verify Redis and PostgreSQL are pre-selected
5. **"Select optional apps"** → Verify only **Firefox** and **Telegram** appear; nothing else

> **Note**: On first run, if gum is not yet installed, everything installs with defaults.

---

## Step 5: Wait for Installation to Complete

The installer will:
- Install system packages via apt
- Install gum (the TUI tool)
- Install terminal tools (zsh, neovim, zellij, starship, etc.)
- Install Docker and databases
- Install desktop apps (Alacritty, Chrome, VS Code, etc.)
- Configure GNOME extensions, themes, and keybindings
- Prompt for reboot

**After reboot, re-login.**

---

## Step 6: Verification Checklist

### 6a. First-Run Choices Verification
- [ ] `gum choose` menu shows only **Firefox** and **Telegram** as optional apps
- [ ] Firefox and Telegram are **not pre-selected**
- [ ] **Cozy**, **Localsend**, and **Minecraft** do NOT appear anywhere
- [ ] `env | grep Romeokub_FIRST_RUN` shows language and DB selections

### 6b. Terminal Environment
- [ ] `echo $SHELL` → `/usr/bin/zsh`
- [ ] `starship --version` → prints version
- [ ] `nvim --version` → prints Neovim version
- [ ] `zellij --version` → prints Zellij version
- [ ] `btop --version` → prints btop version
- [ ] `lazygit --version` → prints LazyGit version

### 6c. Shell Configs Applied
- [ ] `~/.zshrc` contains starship config
- [ ] `~/.config/starship.toml` exists
- [ ] `~/.config/alacritty/` exists with config
- [ ] `~/.config/zellij/` exists with config

### 6d. Neovim + LazyVim
- [ ] `nvim` opens without errors
- [ ] LazyVim plugins load (check with `:Lazy` in Neovim)
- [ ] No error messages on startup

### 6e. Desktop Apps Installed
- [ ] **Alacritty** appears in app grid
- [ ] **Google Chrome** appears in app grid
- [ ] **VS Code** appears in app grid
- [ ] **Obsidian** appears in app grid
- [ ] **Pinta** appears in app grid

### 6f. Dock Favorites
- [ ] Chrome, Alacritty, Neovim, VS Code, WhatsApp appear in dock
- [ ] **Steam, Signal, Zoom, Docker, 1Password are NOT in dock**
- [ ] Run `gsettings get org.gnome.shell favorite-apps` to verify

### 6g. GNOME Extensions
- [ ] Open **Extensions** app → verify these are enabled:
  - [ ] Tactile (window tiling)
  - [ ] Just Perfection
  - [ ] Blur My Shell
  - [ ] Space Bar
  - [ ] TopHat
  - [ ] Alphabetical App Grid
  - [ ] GSconnect
  - [ ] App Indicators
  - [ ] Vitals
  - [ ] App Hider
- [ ] **Ubuntu Dock** should remain enabled (not replaced by dash-to-dock)
- [ ] **Tiling Assistant** should be disabled

### 6h. Tactile Window Tiling
- [ ] Press `Super+T` → tile overlay appears
- [ ] Press `1` → workspace 1 activates (4-column grid)
- [ ] Press `2` → workspace 2 activates (4-column grid)
- [ ] Press `Q/W/E` tiles in layout 1 → windows tile correctly

### 6i. Theme (Tokyo Night)
- [ ] GTK theme is **Yaru-magenta-dark**
- [ ] Icon theme is **Yaru-magenta**
- [ ] Wallpaper is set (Tokyo Night background)
- [ ] TopHat indicator visible in top-right panel

### 6j. TopHat Panel Indicator
- [ ] TopHat shows **network usage** (bits/second)
- [ ] TopHat does NOT show CPU, MEM, or Disk icons
- [ ] Accent color uses system magenta

### 6k. GNOME Keybindings
Test the following shortcuts:

| Shortcut | Expected Action |
|---|---|
| `Super+W` | Close window |
| `Super+Up` | Maximize window |
| `Alt+1` through `Alt+6` | Switch to workspace 1-6 |
| `Ctrl+Left/Right` | Switch to adjacent workspace |
| `Shift+Alt+1` through `Shift+Alt+6` | Move window to workspace 1-6 |
| `Super+Space` | Open Ulauncher |
| `Ctrl+Print` | Open Flameshot |
| `Shift+F11` | Toggle fullscreen |

- [ ] Verify all custom keybindings with `gsettings list-recursively | grep keybindings | head -30`

### 6l. Blur My Shell
- [ ] **Overview blur**: open Activities, workspace should have blur background
- [ ] **Dash-to-dock blur**: dock should have blurred/translucent background
- [ ] Panel remains sharp (no blur on top bar)
- [ ] No blur on lockscreen

### 6m. App Grid Folder Organization
- [ ] **Xtra** folder contains: Language Selector, Power Stats, Yelp, Eye of GNOME
- [ ] **LibreOffice** folder contains all LibreOffice apps
- [ ] **Web Apps** folder exists (if web apps installed)

### 6n. App Grid Cleanup
- [ ] **btop.desktop** removed from app grid (runs in Alacritty)
- [ ] **Flameshot** removed from app grid (launched via hotkey)
- [ ] **System Monitor** removed from app grid (replaced by btop)
- [ ] ImageMagick icon removed from app grid

### 6o. Post-Install Menu
- [ ] Run `romeokube` command
- [ ] "Install application" menu appears
- [ ] **Firefox** is in the install menu
- [ ] **Telegram** is in the install menu
- [ ] **Minecraft** is NOT in the menu
- [ ] **Localsend** is NOT in the menu
- [ ] **Cozy** is NOT in the menu

---

## Step 7: Cleanup and Snapshot

After successful testing:

```bash
# Take a clean snapshot for future testing
qemu-img snapshot -c clean ~/romeokube-test.qcow2

# Or delete the VM entirely
qemu-img convert -O qcow2 ~/romeokube-test.qcow2 ~/romeokube-clean.qcow2
rm ~/romeokube-test.qcow2
```

---

## Quick Re-test After Changes

If you've made changes and want to re-test quickly:

```bash
# Start from the clean snapshot
qemu-system-x86_64 \
  -enable-kvm -m 6G -smp 4 \
  -drive file=~/romeokube-test.qcow2,format=qcow2 \
  -vga virtio -display gtk

# Inside VM, reset to state before Romeokube run:
# (Delete Romeokube and ~/.local/share/Romeokube, re-clone, re-run)
```

---

## Common Issues

| Symptom | Likely Cause | Fix |
|---|---|---|
| `gum: command not found` | gum not installed yet | First installer runs `app-gum.sh` before menu |
| Extensions fail to install | `gext` not working in VM | Check VM has internet access |
| Theme not applied | Background file missing | Copy `themes/tokyo-night/background.jpg` to `~/.local/share/backgrounds/` |
| Touchpad not working in VM | QEMU input config | Add `-device virtio-tablet` to VM launch |
| Very slow VM | KVM not enabled | Verify `/dev/kvm` exists and is accessible |
| TopHat shows nothing | Extension not enabled | Check `gnome-extensions list --enabled` |

---

## Testing Specific Changes

When you modify a specific component, focus the checklist on that area:

- **Changed GNOME extensions?** → Sections 6g, 6h, 6l
- **Changed themes?** → Sections 6e, 6i, 6j
- **Changed hotkeys?** → Section 6k
- **Changed dock?** → Section 6f
- **Changed first-run choices?** → Sections 6a, 6o
- **Changed terminal tools?** → Sections 6b, 6c, 6d
- **Changed app grid?** → Sections 6e, 6m, 6n
