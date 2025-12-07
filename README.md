# macOS Setup Guide

This guide outlines the steps to set up your development environment using the provided scripts.

## Table of Contents

- [Before You Begin](#before-you-begin)
- [Usage](#usage)
- [Individual Setup Scripts](#individual-setup-scripts)
- [Clearing Your Setup](#clearing-your-setup)

## Before You Begin

Before running the setup scripts, ensure you have:

1.  **Homebrew:** The scripts rely on Homebrew for package management. Install it from [brew.sh](https://brew.sh/).
2.  **Docker Hub Login:** If you plan to use Docker, ensure you have started Docker Desktop and are logged into Docker Hub.
    ```bash
    docker login
    ```
3.  **Railway Login:** If you plan to use Railway, ensure you are logged into Railway CLI.
    ```bash
    railway login
    ```
4.  **Terminal Font Setup:** Review `setup-fonts.sh` and ensure any necessary fonts are installed. You may need to manually configure your terminal to use the desired font after installation.

## Usage

To run the main setup script, execute:

```bash
./main.sh
```

This script will orchestrate the execution of other setup scripts.

## Individual Setup Scripts

You can also run individual setup scripts as needed:

*   `./setup-check.sh`: Checks for prerequisites.
*   `./setup-docker.sh`: Sets up Docker.
*   `./setup-fonts.sh`: Installs fonts.
*   `./setup-railway.sh`: Sets up Railway CLI.
*   `./setup-shell.sh`: Configures your shell.
*   `./setup-ssh.sh`: Sets up SSH.
*   `./setup-terraform.sh`: Sets up Terraform.

## Clearing Your Setup

To clear parts of your setup, you might need to:

*   **Homebrew Packages:** Use `brew uninstall` for the tools installed (e.g., `brew uninstall starship`). For cask applications like Docker, use `brew uninstall --cask docker`.
*   **Docker:** Remove Docker images, containers, or volumes. Use `docker system prune` with caution.
*   **Fonts:** Manually uninstall fonts or use `brew uninstall --cask font-0xproto-nerd-font`.
*   **Railway:** Log out from Railway CLI or remove Railway-related configuration files.
*   **Shell/SSH/Terraform:** Revert changes made by the respective setup scripts, which may involve editing dotfiles (e.g., `.zshrc`, `~/.ssh/config`) or removing installed tools/plugins.
