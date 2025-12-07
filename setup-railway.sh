#!/bin/bash
# setup-railway.sh - Install Railway CLI

set -e

echo "=================================="
echo "Installing Railway CLI"
echo "=================================="

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Error: Homebrew is not installed. Please install it first."
    exit 1
fi

echo "Installing Railway CLI..."
brew install railway

# Verify installation
RAILWAY_VERSION=$(railway version)
echo "✓ Railway CLI installed: $RAILWAY_VERSION"

echo ""
echo "To login to Railway, run: railway login"
