#!/bin/bash

# Install zsh if not already installed
sudo apt install -y zsh

# Set zsh as the default shell if not already set
if [[ "$SHELL" != *"zsh"* ]]; then
    chsh -s "$(which zsh)"
fi

# Install zimfw (zsh-improved framework)
if [ ! -d ~/.zim ]; then
    git clone --recursive https://github.com/zimfw/zimfw.git ~/.zim
fi

# Install starship prompt
if ! command -v starship &> /dev/null; then
    curl -sS https://starship.rs/install.sh | sh -s -- -y
fi

# Backup existing zshrc if it exists
[ -f ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.bak

# Create new zshrc with zim and starship configuration
cat > ~/.zshrc << 'EOF'
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/starship/init.sh" ]]; then
    source "${XDG_CACHE_HOME:-$HOME/.cache}/starship/init.sh"
fi

# Start configuration added by Romeokub
# Initialize zim
ZIM_HOME=${ZDOTDIR:-${HOME}}/.zim

# Use zim for configuration
if [[ -s ${ZIM_HOME}/init.zsh ]]; then
    source "${ZIM_HOME}"/init.zsh
fi

# Load Romeokub's shell configuration
source ~/.local/share/Romeokub/defaults/bash/shell

# Load Romeokub's aliases
source ~/.local/share/Romeokub/defaults/bash/aliases

# Load Romeokub's functions
source ~/.local/share/Romeokub/defaults/bash/functions

# Load Romeokub's init configurations (fzf, zoxide, mise)
source ~/.local/share/Romeokub/defaults/bash/init

# End configuration added by Romeokub
EOF

# Load the PATH for use later in the installers
source ~/.local/share/Romeokub/defaults/bash/shell

# Backup and configure inputrc
[ -f ~/.inputrc ] && mv ~/.inputrc ~/.inputrc.bak
cp ~/.local/share/Romeokub/configs/inputrc ~/.inputrc

# Configure zim by creating .zimrc
cat > ~/.zimrc << 'EOF'
zmodule zsh-users/zsh-syntax-highlighting
zmodule zsh-users/zsh-history-substring-search
zmodule zsh-users/zsh-completions
zmodule marlonrichert/zsh-autocomplete
zmodule zdharma-continuum/fast-syntax-highlighting
zmodule zdharma-continuum/history-search-multi-word
zmodule Aloxaf/fzf-tab
zmodule hlissner/zsh-autopair
EOF

# Install zim modules
if [ -d ~/.zim ]; then
    ~/.zim/zimfw install
fi

# Configure starship prompt
if command -v starship &> /dev/null; then
    # Create starship config directory if it doesn't exist
    mkdir -p ~/.config/starship
    # Copy Romeokub's starship configuration
    cp ~/.local/share/Romeokub/configs/starship.toml ~/.config/starship/config.toml
    # Initialize starship in zsh
    starship init zsh > ~/.zim/modules/starship/init.zsh
else
    # If starship installation failed, create a basic prompt
    echo 'PS1="%n@%m %~ %# "' >> ~/.zshrc
fi