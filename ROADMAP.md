# Romeokube Implementation Roadmap & Tasks

This document contains a list of implementation tasks to capture the host system settings, extend tool management, and verify setup correctness using QEMU virtual machines.

---

## 1. Capture Current Extensions & Themes Configuration
**Goal:** Automate capturing the exact GNOME extensions and theme setups active on the current machine and incorporate them into the Romeokube setup files.

### Action Plan
1. **Identify Installed Extensions:**
   Run the following command to get a list of active extensions:
   ```bash
   gnome-extensions list --enabled
   ```
2. **Export Extension Settings:**
   For each active extension, backup its `gsettings` schema values. For example, for a specific extension `example-extension`:
   ```bash
   gsettings list-recursively org.gnome.shell.extensions.example-extension
   ```
3. **Capture Active Theme Settings:**
   Export current GTK, Icon, Cursor, and Shell themes:
   ```bash
   gsettings get org.gnome.desktop.interface gtk-theme
   gsettings get org.gnome.desktop.interface icon-theme
   gsettings get org.gnome.desktop.interface cursor-theme
   gsettings get org.gnome.shell.extensions.user-theme name
   ```
4. **Integration:**
   * Add extension zip/apt package installation to [`set-gnome-extensions.sh`](file:///home/romeo/Desktop/Romeokube/install/desktop/set-gnome-extensions.sh).
   * Update [`set-gnome-theme.sh`](file:///home/romeo/Desktop/Romeokube/install/desktop/set-gnome-theme.sh) with captured theme names.

---

## 2. Replicate OS Keyboard Shortcuts & Keybindings
**Goal:** Extract all custom and default keyboard bindings from the current operating system and script their replication inside the repository.

### Action Plan
1. **Export Keyboard Shortcuts:**
   Use `dconf` to dump the custom keybindings and settings paths:
   ```bash
   # Dump custom keybindings path list
   gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings

   # Dump all settings under media-keys and keybindings
   dconf dump /org/gnome/settings-daemon/plugins/media-keys/ > custom_keys.dconf
   dconf dump /org/gnome/desktop/wm/keybindings/ > wm_keys.dconf
   ```
2. **Replicate in Romeokube:**
   Convert the output to a sequence of `gsettings set` or `dconf load` commands in [`set-gnome-hotkeys.sh`](file:///home/romeo/Desktop/Romeokube/install/desktop/set-gnome-hotkeys.sh).

---

## 3. Guide/Mechanism for Adding New Tools & Packages
**Goal:** Document and streamline the process of adding new tools, either as selectable options or included by default.

### To Include by Default (Always Installed)
1. **Terminal Utilities:**
   * Add an installation script: `install/terminal/app-<tool>.sh`.
   * Reference it in [`install/terminal.sh`](file:///home/romeo/Desktop/Romeokube/install/terminal.sh) or let it auto-run if it resides in `install/terminal/`.
2. **Desktop Apps:**
   * Add an installation script: `install/desktop/app-<tool>.sh`.
   * Ensure it is sourced during the desktop setup pass.

### To Include as Selectable Options
1. **First-Run Prompt Choices:**
   * Add the application to the `OPTIONAL_APPS` array in [`first-run-choices.sh`](file:///home/romeo/Desktop/Romeokube/install/first-run-choices.sh).
   * Put the installer script at `install/desktop/optional/app-<tool-lowercase>.sh`.
   * Create an uninstaller script at `uninstall/app-<tool-lowercase>.sh`.
2. **Post-Install Menu TUI:**
   * Add a label and description line to the `CHOICES` array in [`install.sh`](file:///home/romeo/Desktop/Romeokube/bin/romeokube-sub/install.sh).
   * Map the option's lowercase name to the script path inside the `case` statement in `install.sh`.

---

## 4. QA Checklist for Verifying Setup in QEMU
**Goal:** Provide a comprehensive step-by-step checklist to test the repository installation scripts end-to-end using disposable QEMU Ubuntu VM instances.

### Step 1: Provision a New Ubuntu QEMU Instance
Run the following commands on the host machine to create a raw VM image and boot the Ubuntu 24.04 installer ISO:
```bash
# 1. Create a 30GB disk image
qemu-img create -f qcow2 ubuntu-test.qcow2 30G

# 2. Boot the installer ISO (Allocates 4 CPU cores, 6GB RAM, and enables KVM speedups)
qemu-system-x86_64 -enable-kvm -m 6G -smp 4 \
  -drive file=ubuntu-test.qcow2,format=qcow2 \
  -cdrom /path/to/ubuntu-24.04-desktop-amd64.iso \
  -boot d -vga virtio -display gtk
```
*Follow the UI setup to perform a standard Ubuntu Desktop installation, then reboot the VM.*

### Step 2: Boot & Run Romeokube Bootstrap Inside VM
Start the installed VM:
```bash
qemu-system-x86_64 -enable-kvm -m 6G -smp 4 \
  -drive file=ubuntu-test.qcow2,format=qcow2 \
  -vga virtio -display gtk -net nic -net user
```
Inside the VM terminal, fetch your current branch/repository and execute the installer:
```bash
# Clone the repository and execute boot.sh
git clone https://github.com/chaudhary-tushar/Romeokube.git
cd Romeokube
bash boot.sh
```

### Step 3: Verification Checklist
Verify each of the following components after installation finishes:

- [ ] **First Run Choices UI:**
  - `gum choose` menu displays optional apps, languages, and databases correctly.
  - Firefox and Telegram show up as available options but are **not** pre-selected.
  - Cozy, Localsend, and Minecraft do not appear anywhere in the selection lists.
- [ ] **Environment Variables:**
  - Run `env | grep Romeokub_FIRST_RUN` to verify preferences were exported correctly.
- [ ] **Terminal Tools Verification:**
  - Verify `zsh` is set as the default shell.
  - Run `starship --version` and check if prompt styling loads.
  - Open `neovim` (`nvim`), check if LazyVim configurations boot up error-free.
  - Run `zellij --version` and `btop` to verify terminal tools function.
- [ ] **Desktop Apps Verification:**
  - Check that applications (Alacritty, Brave, VS Code, Firefox, Telegram, etc.) are available in the Application Grid.
  - Open terminal and confirm `gsettings` favorite apps match the configured dock shortcuts (with Localsend successfully absent).
- [ ] **Keyboard Shortcuts Verification:**
  - Test custom hotkeys mapped in `set-gnome-hotkeys.sh`.
- [ ] **Optional Apps Installer Menu:**
  - Open the post-install UI with `romeokube` command.
  - Select "Install application" and check that Firefox/Telegram are installable and Minecraft/Localsend are removed.
