#!/usr/bin/env bash

# ============================================================
# Development Environment Check
#
# Supported environments:
# - Windows Git Bash
# - Ubuntu WSL
#
# Infrastructure services such as Docker are centralized
# in the Homelab and are optional on development workstations.
# ============================================================

set -u

PASS_COUNT=0
WARN_COUNT=0
FAIL_COUNT=0

ENVIRONMENT="unknown"
PYTHON_COMMAND=""
PIP_COMMAND=""

print_header() {
    printf "\n============================================================\n"
    printf "%s\n" "$1"
    printf "============================================================\n"
}

print_success() {
    printf "[OK]   %-22s %s\n" "$1" "$2"
    PASS_COUNT=$((PASS_COUNT + 1))
}

print_warning() {
    printf "[WARN] %-22s %s\n" "$1" "$2"
    WARN_COUNT=$((WARN_COUNT + 1))
}

print_failure() {
    printf "[FAIL] %-22s %s\n" "$1" "$2"
    FAIL_COUNT=$((FAIL_COUNT + 1))
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

get_first_line() {
    eval "$1" 2>&1 | head -n 1
}

check_required_command() {
    local command_name="$1"
    local display_name="$2"
    local version_command="$3"

    if command_exists "$command_name"; then
        print_success "$display_name" "$(get_first_line "$version_command")"
    else
        print_failure "$display_name" "not installed"
    fi
}

check_recommended_command() {
    local command_name="$1"
    local display_name="$2"
    local version_command="$3"

    if command_exists "$command_name"; then
        print_success "$display_name" "$(get_first_line "$version_command")"
    else
        print_warning "$display_name" "recommended tool not installed"
    fi
}

check_optional_command() {
    local command_name="$1"
    local display_name="$2"
    local version_command="$3"

    if command_exists "$command_name"; then
        print_success "$display_name" "$(get_first_line "$version_command")"
    else
        print_warning "$display_name" "optional tool not installed"
    fi
}

detect_environment() {
    if grep -qi microsoft /proc/version 2>/dev/null; then
        ENVIRONMENT="ubuntu-wsl"
        return
    fi

    case "$(uname -s)" in
        MINGW* | MSYS* | CYGWIN*)
            ENVIRONMENT="windows-git-bash"
            ;;
        Linux)
            ENVIRONMENT="linux"
            ;;
        Darwin)
            ENVIRONMENT="macos"
            ;;
        *)
            ENVIRONMENT="unknown"
            ;;
    esac
}

detect_python() {
    if command_exists python3; then
        PYTHON_COMMAND="python3"
    elif command_exists python; then
        PYTHON_COMMAND="python"
    fi

    if command_exists pip3; then
        PIP_COMMAND="pip3"
    elif command_exists pip; then
        PIP_COMMAND="pip"
    fi
}

check_python() {
    if [[ -n "$PYTHON_COMMAND" ]]; then
        print_success "Python" "$("$PYTHON_COMMAND" --version 2>&1)"
    else
        print_failure "Python" "python or python3 not installed"
    fi

    if [[ -n "$PIP_COMMAND" ]]; then
        print_success "pip" "$(get_first_line "$PIP_COMMAND --version")"
    else
        print_failure "pip" "pip or pip3 not installed"
    fi
}

check_git_configuration() {
    local git_user_name
    local git_user_email
    local git_default_branch
    local git_auto_crlf

    git_user_name=$(git config --global user.name || true)
    git_user_email=$(git config --global user.email || true)
    git_default_branch=$(git config --global init.defaultBranch || true)
    git_auto_crlf=$(git config --global core.autocrlf || true)

    if [[ -n "$git_user_name" ]]; then
        print_success "Git user.name" "$git_user_name"
    else
        print_failure "Git user.name" "not configured"
    fi

    if [[ -n "$git_user_email" ]]; then
        print_success "Git user.email" "$git_user_email"
    else
        print_failure "Git user.email" "not configured"
    fi

    if [[ "$git_default_branch" == "main" ]]; then
        print_success "Default branch" "$git_default_branch"
    else
        print_warning \
            "Default branch" \
            "${git_default_branch:-not configured}"
    fi

    case "$ENVIRONMENT" in
        windows-git-bash)
            if [[ "$git_auto_crlf" == "true" ]]; then
                print_success "core.autocrlf" "$git_auto_crlf"
            else
                print_warning \
                    "core.autocrlf" \
                    "${git_auto_crlf:-recommended: true}"
            fi
            ;;

        ubuntu-wsl | linux)
            if [[ "$git_auto_crlf" == "input" ]]; then
                print_success "core.autocrlf" "$git_auto_crlf"
            else
                print_warning \
                    "core.autocrlf" \
                    "${git_auto_crlf:-recommended: input}"
            fi
            ;;

        *)
            print_warning \
                "core.autocrlf" \
                "${git_auto_crlf:-not configured}"
            ;;
    esac
}

check_ssh_configuration() {
    local ssh_directory="$HOME/.ssh"
    local private_key_found=false

    if [[ -d "$ssh_directory" ]]; then
        for key_file in \
            "$ssh_directory/id_ed25519" \
            "$ssh_directory/id_rsa" \
            "$ssh_directory/id_ecdsa"; do

            if [[ -f "$key_file" ]]; then
                private_key_found=true
                print_success \
                    "SSH private key" \
                    "$(basename "$key_file")"
                break
            fi
        done
    fi

    if [[ "$private_key_found" == false ]]; then
        print_warning \
            "SSH private key" \
            "no standard private key found"
    fi
}

check_github_authentication() {
    if ! command_exists gh; then
        print_warning "GitHub authentication" "GitHub CLI unavailable"
        return
    fi

    if gh auth status >/dev/null 2>&1; then
        local github_account
        github_account=$(gh api user --jq '.login' 2>/dev/null || true)

        print_success \
            "GitHub authentication" \
            "${github_account:-authenticated}"
    else
        print_warning "GitHub authentication" "not authenticated"
    fi
}

check_vscode() {
    if command_exists code; then
        print_success "VS Code" "$(get_first_line "code --version")"

        if [[ "$ENVIRONMENT" == "ubuntu-wsl" ]] &&
            [[ -d "$HOME/.vscode-server" ]]; then
            print_success "VS Code Server" "installed"
        fi
    else
        print_failure "VS Code" "code command not available"
    fi
}

check_docker() {
    if command_exists docker; then
        print_success "Docker" "$(get_first_line "docker --version")"

        if docker compose version >/dev/null 2>&1; then
            print_success \
                "Docker Compose" \
                "$(docker compose version 2>&1)"
        else
            print_warning "Docker Compose" "not available"
        fi
    else
        print_warning \
            "Docker" \
            "not installed locally; Homelab is the primary host"

        print_warning \
            "Docker Compose" \
            "not installed locally; Homelab is the primary host"
    fi
}

check_platform_integration() {
    case "$ENVIRONMENT" in
        windows-git-bash)
            if command_exists wsl; then
                print_success "WSL" "available"
            else
                print_warning "WSL" "not available"
            fi

            check_optional_command \
                "tailscale" \
                "Tailscale" \
                "tailscale version"
            ;;

        ubuntu-wsl)
            print_success "WSL 2" "Ubuntu running under WSL"

            if [[ "$PWD" == /mnt/* ]]; then
                print_success \
                    "Windows workspace" \
                    "repository stored under /mnt"
            else
                print_warning \
                    "Windows workspace" \
                    "repository is outside /mnt"
            fi

            if command_exists tailscale; then
                print_success \
                    "Tailscale" \
                    "$(get_first_line "tailscale version")"
            else
                print_warning \
                    "Tailscale" \
                    "not installed in WSL; Windows client may be used"
            fi
            ;;

        linux)
            check_optional_command \
                "tailscale" \
                "Tailscale" \
                "tailscale version"
            ;;

        *)
            print_warning \
                "Platform integration" \
                "unsupported or unidentified environment"
            ;;
    esac
}

detect_environment
detect_python

print_header "Development Environment Check"

printf "Machine:     %s\n" "$(hostname)"
printf "Environment: %s\n" "$ENVIRONMENT"
printf "Kernel:      %s\n" "$(uname -srm)"
printf "Shell:       %s\n" "${SHELL:-unknown}"
printf "Directory:   %s\n" "$(pwd)"
printf "Date:        %s\n" "$(date '+%Y-%m-%d %H:%M:%S')"

print_header "Required tools"

check_required_command "git" "Git" "git --version"
check_required_command "ssh" "OpenSSH" "ssh -V"
check_required_command "node" "Node.js" "node --version"
check_required_command "npm" "npm" "npm --version"
check_python
check_vscode

print_header "Recommended tools"

check_recommended_command "gh" "GitHub CLI" "gh --version"
check_recommended_command "pnpm" "pnpm" "pnpm --version"
check_recommended_command "uv" "uv" "uv --version"

print_header "Git configuration"

check_git_configuration

print_header "SSH and GitHub"

check_ssh_configuration
check_github_authentication

print_header "Platform integration"

check_platform_integration

print_header "Optional local infrastructure"

check_docker

print_header "Summary"

printf "Passed:   %d\n" "$PASS_COUNT"
printf "Warnings: %d\n" "$WARN_COUNT"
printf "Failures: %d\n" "$FAIL_COUNT"

if [[ "$FAIL_COUNT" -gt 0 ]]; then
    printf "\nEnvironment status: INCOMPLETE\n"
    exit 1
fi

if [[ "$WARN_COUNT" -gt 0 ]]; then
    printf "\nEnvironment status: READY WITH RECOMMENDATIONS\n"
    exit 0
fi

printf "\nEnvironment status: READY\n"
exit 0