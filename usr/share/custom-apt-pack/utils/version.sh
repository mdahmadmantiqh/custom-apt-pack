# ==============================================================================
# usr/share/custom-apt-pack/utils/version.sh
# ==============================================================================
#!/bin/bash

# Version information for custom-apt-pack

# --- Version Constants ---
declare -r APP_NAME="custom-apt-pack"
declare -r APP_VERSION="1.0.0"
declare -r APP_AUTHOR="Md Ahmad"
declare -r APP_LICENSE="MIT"
declare -r APP_DESCRIPTION="Professional CLI tool for automated APT and Snap package management"

# --- Show Version Information ---
show_version() {
    echo -e "${COLOR_GREEN}${APP_NAME}${COLOR_RESET} v${APP_VERSION}"
    echo
    echo -e "${COLOR_CYAN}Description:${COLOR_RESET} ${APP_DESCRIPTION}"
    echo -e "${COLOR_CYAN}Author:${COLOR_RESET}      ${APP_AUTHOR}"
    echo -e "${COLOR_CYAN}License:${COLOR_RESET}     ${APP_LICENSE}"
    echo
    echo -e "${COLOR_CYAN}System Information:${COLOR_RESET}"
    echo "  OS: $(lsb_release -d 2>/dev/null | cut -f2 || echo "Unknown")"
    echo "  Kernel: $(uname -r)"
    echo "  Shell: ${SHELL##*/}"
    echo
    echo -e "${COLOR_CYAN}Dependencies:${COLOR_RESET}"
    echo "  APT: $(apt --version 2>/dev/null | head -1 || echo "Not found")"
    echo "  Snap: $(snap version 2>/dev/null | grep "snap " | awk '{print $2}' || echo "Not found")"
}

# --- Check Dependencies ---
check_dependencies() {
    local missing_deps=()
    
    # Check for required commands
    command -v apt >/dev/null 2>&1 || missing_deps+=("apt")
    command -v sudo >/dev/null 2>&1 || missing_deps+=("sudo")
    
    # Check for optional commands
    if ! command -v snap >/dev/null 2>&1; then
        log_warn "Snap is not installed - snap functionality will be disabled"
    fi
    
    if [[ ${#missing_deps[@]} -gt 0 ]]; then
        log_error "Missing required dependencies: ${missing_deps[*]}"
        return 1
    fi
    
    return 0
}
