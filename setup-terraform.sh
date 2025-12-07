#!/bin/bash
# setup-terraform.sh - Install Terraform

set -e

echo "=================================="
echo "Installing Terraform"
echo "=================================="

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Error: Homebrew is not installed. Please install it first."
    exit 1
fi

echo "Installing Terraform..."
brew install terraform

# Verify installation
TERRAFORM_VERSION=$(terraform version | head -n1)
echo "✓ Terraform installed: $TERRAFORM_VERSION"
