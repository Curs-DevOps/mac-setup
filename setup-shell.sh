#!/bin/bash
# setup-shell.sh - Setup Zsh, Starship, and plugins

set -e

echo "=================================="
echo "Setting up Zsh and Starship"
echo "=================================="

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Error: Homebrew is not installed. Please install it first."
    exit 1
fi

# Install Starship
echo "Installing Starship..."
brew install starship

# Install zsh-autosuggestions
echo "Installing zsh-autosuggestions..."
brew install zsh-autosuggestions

# Install zsh-syntax-highlighting
echo "Installing zsh-syntax-highlighting..."
brew install zsh-syntax-highlighting

# Create .zshrc
echo "Configuring .zshrc..."
cat > ~/.zshrc << 'EOF'
# Zsh configuration

# History
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Starship prompt
eval "$(starship init zsh)"

# Aliases
alias ll='ls -lahG'
alias gs='git status'
alias gc='git commit'
alias gp='git push'
alias gl='git pull'
EOF

echo "✓ Shell setup complete"
