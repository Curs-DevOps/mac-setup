#!/bin/bash
# setup-fonts.sh - Install 0xProto Nerd Font

set -e

echo "=================================="
echo "Installing 0xProto Nerd Font"
echo "=================================="

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Error: Homebrew is not installed. Please install it first."
    exit 1
fi

echo "Tapping font repository..."
brew tap homebrew/cask-fonts

echo "Installing 0xProto Nerd Font..."
brew install --cask font-0xproto-nerd-font

echo "✓ 0xProto Nerd Font installed"
echo ""
echo "To use the font in your terminal:"
echo "  Set your terminal font to '0xProto Nerd Font'"
