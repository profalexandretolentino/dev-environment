#!/usr/bin/env bash

# ==============================================================================
# Development Environment Bootstrap
# ==============================================================================
#
# Prepares the primary Ubuntu WSL development environment.
#
# Architecture:
#
#   Windows
#   ├── Visual Studio Code
#   └── Tailscale
#           │
#           ▼
#   Ubuntu WSL
#   ├── Git
#   ├── GitHub CLI
#   ├── SSH
#   ├── Node.js
#   ├── npm
#   ├── pnpm
#   ├── Python
#   ├── pip
#   ├── uv
#   └── Bash
#           │
#           ▼
#   Homelab
#   ├── Docker
#   ├── Docker Compose
#   └── Infrastructure services
#
# This script intentionally does not install:
#
#   - Docker
#   - Docker Compose
#   - Tailscale
#   - Visual Studio Code for Linux
#
# Usage:
#
#   chmod +x scripts/bootstrap.sh
#   ./scripts/bootstrap.sh
#
# ==============================================================================

set -Eeuo pipefail

# ------------------------------------------------------------------------------
# Output helpers
# ------------------------------------------------------------------------------

readonly RESET="\033[0m"
readonly BOLD="\033[1m"
readonly GREEN="\033[32m"
readonly YELLOW="\033[33m"
readonly RED="\033[31m"
readonly BLUE="\033[34m"

log_info() {
    printf "${BLUE}[INFO]${RESET} %s\n" "$1"
}

log_success() {
    printf "${GREEN}[OK]${RESET} %s\n" "$1"
}

log_warning() {
    printf "${YELLOW}[WARN]${RESET} %s\n" "$1"
}

log_error() {
    printf "${RED}[ERROR]${RESET} %s\n" "$1" >&2
}

section() {
    printf '\n%b%s%b\n' "$BOLD" \
        "============================================================" "$RESET"
    printf '%b%s%b\n' "$BOLD" "$1" "$RESET"
    printf '%b%s%b\n' "$BOLD" \
        "============================================================" "$RESET"
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# ------------------------------------------------------------------------------
# Error handling
# ------------------------------------------------------------------------------

on_error() {
    local exit_code=$?
    local line_number=${1:-unknown}

    printf "\n"
    log_error "Bootstrap failed near line ${line_number}."
    log_error "Exit code: ${exit_code}"

    exit "$exit_code"
}

trap 'on_error "$LINENO"' ERR

# ------------------------------------------------------------------------------
# Environment validation
# ------------------------------------------------------------------------------

validate_environment() {
    section "Validating environment"

    if [[ "$(uname -s)" != "Linux" ]]; then
        log_error "This script must be executed on Linux."
        exit 1
    fi

    if [[ ! -f /etc/os-release ]]; then
        log_error "Unable to identify the Linux distribution."
        exit 1
    fi

    # shellcheck disable=SC1091
    source /etc/os-release

    if [[ "${ID:-}" != "ubuntu" ]]; then
        log_error "This bootstrap currently supports Ubuntu only."
        log_error "Detected distribution: ${PRETTY_NAME:-unknown}"
        exit 1
    fi

    if grep -qiE "(microsoft|wsl)" /proc/version 2>/dev/null; then
        log_success "Ubuntu WSL detected."
    else
        log_warning "Ubuntu detected, but WSL was not confirmed."
        log_warning "The script may still work, but this is not the target architecture."
    fi

    if [[ "$EUID" -eq 0 ]]; then
        log_error "Do not run this script directly as root."
        log_error "Run it as your regular user. The script will use sudo when required."
        exit 1
    fi

    if ! command_exists sudo; then
        log_error "sudo is required but was not found."
        exit 1
    fi

    log_success "Environment validation completed."
}

# ------------------------------------------------------------------------------
# Package management
# ------------------------------------------------------------------------------

update_package_index() {
    section "Updating Ubuntu package index"

    sudo apt-get update

    log_success "Package index updated."
}

install_apt_packages() {
    section "Installing base development packages"

    local packages=(
        bash
        build-essential
        ca-certificates
        curl
        file
        git
        gnupg
        jq
        openssh-client
        python3
        python3-pip
        python3-venv
        shellcheck
        unzip
        wget
        zip
    )

    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "${packages[@]}"

    log_success "Base development packages installed."
}

# ------------------------------------------------------------------------------
# Git
# ------------------------------------------------------------------------------

configure_git_defaults() {
    section "Configuring Git defaults"

    git config --global init.defaultBranch main
    git config --global core.autocrlf input
    git config --global core.eol lf
    git config --global pull.ff only
    git config --global fetch.prune true
    git config --global push.autoSetupRemote true

    log_success "Git default branch configured as main."
    log_success "Git line-ending strategy configured for LF."
    log_success "Fast-forward-only pull strategy enabled."
    log_success "Automatic remote branch setup enabled."

    if [[ -z "$(git config --global --get user.name || true)" ]]; then
        log_warning "Git user.name is not configured."
        log_warning 'Configure it with: git config --global user.name "<your-name>"'
    else
        log_success "Git user.name is configured."
    fi

    if [[ -z "$(git config --global --get user.email || true)" ]]; then
        log_warning "Git user.email is not configured."
        log_warning 'Configure it with: git config --global user.email "<your-email>"'
    else
        log_success "Git user.email is configured."
    fi
}

# ------------------------------------------------------------------------------
# GitHub CLI
# ------------------------------------------------------------------------------

install_github_cli() {
    section "Installing GitHub CLI"

    if command_exists gh; then
        log_success "GitHub CLI is already installed."
        return
    fi

    if apt-cache show gh >/dev/null 2>&1; then
        sudo DEBIAN_FRONTEND=noninteractive apt-get install -y gh
    else
        log_warning "GitHub CLI was not found in the configured Ubuntu repositories."
        log_warning "Follow the official GitHub CLI installation documentation."
        return
    fi

    if command_exists gh; then
        log_success "GitHub CLI installed."
    else
        log_warning "GitHub CLI installation could not be confirmed."
    fi
}

check_github_authentication() {
    section "Checking GitHub authentication"

    if ! command_exists gh; then
        log_warning "GitHub CLI is unavailable."
        return
    fi

    if gh auth status >/dev/null 2>&1; then
        log_success "GitHub CLI authentication is valid."
    else
        log_warning "GitHub CLI is not authenticated."
        log_warning "Authenticate later with: gh auth login"
    fi
}

# ------------------------------------------------------------------------------
# Node.js, npm and pnpm
# ------------------------------------------------------------------------------

install_node_toolchain() {
    section "Installing Node.js toolchain"

    if ! command_exists node || ! command_exists npm; then
        log_info "Installing Node.js and npm from the configured Ubuntu repositories."

        sudo DEBIAN_FRONTEND=noninteractive apt-get install -y nodejs npm
    fi

    if command_exists node; then
        log_success "Node.js is available."
    else
        log_warning "Node.js installation could not be confirmed."
    fi

    if command_exists npm; then
        log_success "npm is available."
    else
        log_warning "npm installation could not be confirmed."
        return
    fi

    if command_exists pnpm; then
        log_success "pnpm is already installed."
        return
    fi

    log_info "Installing pnpm with npm."

    npm install --global pnpm

    if command_exists pnpm; then
        log_success "pnpm installed."
    else
        log_warning "pnpm installation could not be confirmed."
        log_warning "Check the npm global binary directory and PATH."
    fi
}

# ------------------------------------------------------------------------------
# Python, pip and uv
# ------------------------------------------------------------------------------

install_python_toolchain() {
    section "Installing Python toolchain"

    if command_exists python3; then
        log_success "Python is available."
    else
        log_error "Python installation could not be confirmed."
        return
    fi

    if command_exists pip3 || command_exists pip; then
        log_success "pip is available."
    else
        log_warning "pip installation could not be confirmed."
    fi

    if command_exists uv; then
        log_success "uv is already installed."
        return
    fi

    log_info "Installing uv using the official standalone installer."

    curl -LsSf https://astral.sh/uv/install.sh | sh

    # The installer normally places uv in one of these directories.
    export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

    if command_exists uv; then
        log_success "uv installed."
    else
        log_warning "uv was installed but is not yet available in the current PATH."
        log_warning "Open a new terminal and run: uv --version"
    fi
}

# ------------------------------------------------------------------------------
# Shell configuration
# ------------------------------------------------------------------------------

configure_shell_path() {
    section "Configuring shell PATH"

    local shell_profile="$HOME/.bashrc"
    local marker="# Development environment user binaries"
    # Keep variables literal because this line is written to ~/.bashrc.
    # shellcheck disable=SC2016
    local path_line='export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"'

    if grep -Fq "$marker" "$shell_profile" 2>/dev/null; then
        log_success "User binary PATH configuration already exists."
        return
    fi

    {
        printf "\n%s\n" "$marker"
        printf "%s\n" "$path_line"
    } >> "$shell_profile"

    export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

    log_success "User binary directories added to ~/.bashrc."
}

# ------------------------------------------------------------------------------
# SSH
# ------------------------------------------------------------------------------

check_ssh_configuration() {
    section "Checking SSH configuration"

    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"

    local public_keys=(
        "$HOME/.ssh/id_ed25519.pub"
        "$HOME/.ssh/id_rsa.pub"
        "$HOME/.ssh/id_ecdsa.pub"
    )

    local key_found=false
    local key

    for key in "${public_keys[@]}"; do
        if [[ -f "$key" ]]; then
            log_success "SSH public key detected: ${key/#"$HOME"/\~}"
            key_found=true
        fi
    done

    if [[ "$key_found" == false ]]; then
        log_warning "No standard SSH public key was detected."
        log_warning 'Generate one later with: ssh-keygen -t ed25519 -C "<your-email>"'
    fi
}

# ------------------------------------------------------------------------------
# Workspace
# ------------------------------------------------------------------------------

detect_windows_username() {
    local windows_username=""

    if command_exists cmd.exe; then
        windows_username="$(
            cmd.exe /C "echo %USERNAME%" 2>/dev/null |
                tr -d '\r' |
                tail -n 1
        )"
    fi

    printf "%s" "$windows_username"
}

create_workspace() {
    section "Preparing workspace"

    local windows_username
    local workspace_path

    windows_username="$(detect_windows_username)"

    if [[ -n "$windows_username" ]] &&
        [[ -d "/mnt/c/Users/$windows_username" ]]; then
        workspace_path="/mnt/c/Users/$windows_username/Documents/workspace/projects"
    else
        workspace_path="$HOME/workspace/projects"
        log_warning "Windows username could not be detected."
        log_warning "Using a Linux-local workspace instead."
    fi

    mkdir -p "$workspace_path"

    log_success "Workspace available at:"
    printf "  %s\n" "$workspace_path"
}

# ------------------------------------------------------------------------------
# VS Code
# ------------------------------------------------------------------------------

check_vscode() {
    section "Checking Visual Studio Code integration"

    if command_exists code; then
        log_success "Visual Studio Code command is available inside WSL."
    else
        log_warning "The code command is not available inside WSL."
        log_warning "Install Visual Studio Code on Windows with the WSL extension."
        log_warning "Then open a WSL terminal and run: code ."
    fi

    if [[ -d "$HOME/.vscode-server" ]]; then
        log_success "VS Code Server directory detected."
    else
        log_warning "VS Code Server has not been initialized for this user."
        log_warning "It will normally be installed when a WSL project is opened with code ."
    fi
}

# ------------------------------------------------------------------------------
# Repository scripts
# ------------------------------------------------------------------------------

prepare_repository_scripts() {
    section "Preparing repository scripts"

    local script_directory
    script_directory="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    chmod +x "$script_directory/bootstrap.sh"

    if [[ -f "$script_directory/dev-check.sh" ]]; then
        chmod +x "$script_directory/dev-check.sh"
        log_success "dev-check.sh marked as executable."
    else
        log_warning "dev-check.sh was not found beside bootstrap.sh."
    fi

    log_success "Repository scripts prepared."
}

# ------------------------------------------------------------------------------
# Final validation
# ------------------------------------------------------------------------------

run_validation() {
    section "Running environment validation"

    local script_directory
    local check_script

    script_directory="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    check_script="$script_directory/dev-check.sh"

    if [[ ! -x "$check_script" ]]; then
        log_warning "Executable dev-check.sh was not found."
        log_warning "Run the validation manually when it becomes available."
        return
    fi

    if "$check_script"; then
        log_success "Environment validation completed."
    else
        log_warning "Environment validation reported one or more failures."
        log_warning "Review the results above before using the environment."
    fi
}

print_summary() {
    section "Bootstrap completed"

    printf "The Ubuntu WSL development baseline was prepared.\n\n"

    printf "Configured or verified:\n"
    printf "  - Ubuntu WSL environment\n"
    printf "  - Base development packages\n"
    printf "  - Git defaults\n"
    printf "  - GitHub CLI\n"
    printf "  - SSH client and key directory\n"
    printf "  - Node.js and npm\n"
    printf "  - pnpm\n"
    printf "  - Python and pip\n"
    printf "  - uv\n"
    printf "  - Development workspace\n"
    printf "  - Visual Studio Code integration\n\n"

    printf "Intentionally excluded:\n"
    printf "  - Docker\n"
    printf "  - Docker Compose\n"
    printf "  - Tailscale\n"
    printf "  - Homelab services\n\n"

    printf "Recommended next steps:\n"
    printf "  1. Review the dev-check.sh results.\n"
    printf "  2. Configure Git identity if it is missing.\n"
    printf "  3. Authenticate GitHub CLI with: gh auth login\n"
    printf "  4. Add the SSH public key to GitHub when necessary.\n"
    printf "  5. Restart the terminal to reload ~/.bashrc.\n"
}

# ------------------------------------------------------------------------------
# Main
# ------------------------------------------------------------------------------

main() {
    printf '\n%b%s%b\n' \
        "$BOLD" "Development Environment Bootstrap" "$RESET"

    validate_environment
    update_package_index
    install_apt_packages
    configure_git_defaults
    install_github_cli
    install_node_toolchain
    install_python_toolchain
    configure_shell_path
    check_ssh_configuration
    create_workspace
    check_vscode
    prepare_repository_scripts
    check_github_authentication
    run_validation
    print_summary
}

main "$@"