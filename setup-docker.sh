#!/bin/bash
# setup-docker.sh - Install Docker Desktop for Mac

set -e

echo "=================================="
echo "Installing Docker Desktop for Mac"
echo "=================================="

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Error: Homebrew is not installed. Please install it first."
    exit 1
fi

echo "Installing Docker..."
brew install --cask docker

echo "✓ Docker installation complete."
echo ""
echo "Note: You need to start the Docker Desktop application manually for the first time."
echo "      It will then be available in your applications folder."
