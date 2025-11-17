# ==============================================================================
# usr/share/custom-apt-pack/utils/help.sh
# ==============================================================================
#!/bin/bash

# Help system for custom-apt-pack

# --- Show Main Help ---
show_help() {
    echo -e "${COLOR_GREEN}${APP_NAME}${COLOR_RESET} - Professional APT & Snap Package Manager"
    echo
    echo -e "${COLOR_YELLOW}USAGE:${COLOR_RESET}"
    echo "    ${APP_NAME} <command> [options]"
    echo
    echo -e "${COLOR_YELLOW}COMMANDS:${COLOR_RESET}"
    echo -e "    ${COLOR_CYAN}update, up${COLOR_RESET}       Update system packages (APT + Snap)"
    echo -e "    ${COLOR_CYAN}help, -h, --help${COLOR_RESET} Show this help message"
    echo -e "    ${COLOR_CYAN}version, -v${COLOR_RESET}      Show version information"
    echo
    echo -e "${COLOR_YELLOW}UPDATE OPTIONS:${COLOR_RESET}"
    echo -e "    ${COLOR_CYAN}--no-snap${COLOR_RESET}        Skip snap package updates"
    echo -e "    ${COLOR_CYAN}--dry-run${COLOR_RESET}        Show what would be updated without doing it"
    echo -e "    ${COLOR_CYAN}--quiet${COLOR_RESET}          Minimize output"
    echo -e "    ${COLOR_CYAN}--verbose${COLOR_RESET}        Show detailed output"
    echo
    echo -e "${COLOR_YELLOW}EXAMPLES:${COLOR_RESET}"
    echo "    ${APP_NAME} update              # Update all packages"
    echo "    ${APP_NAME} update --no-snap    # Update only APT packages"
    echo "    ${APP_NAME} update --dry-run    # Preview updates"
    echo "    ${APP_NAME} version             # Show version info"
    echo
    echo -e "${COLOR_YELLOW}ENVIRONMENT VARIABLES:${COLOR_RESET}"
    echo -e "    ${COLOR_CYAN}LOG_LEVEL${COLOR_RESET}         Set logging level (DEBUG, INFO, WARN, ERROR)"
    echo -e "    ${COLOR_CYAN}ENABLE_TIMESTAMPS${COLOR_RESET} Enable/disable timestamps (true/false)"
    echo
    echo -e "${COLOR_YELLOW}MORE INFO:${COLOR_RESET}"
    echo "    For detailed documentation, visit: https://github.com/md-ahmad/custom-apt-pack"
    echo "    Report issues at: https://github.com/md-ahmad/custom-apt-pack/issues"
}

# --- Show Command-Specific Help ---
show_command_help() {
    local command="$1"
    
    case "$command" in
        update)
            echo -e "${COLOR_GREEN}${APP_NAME} update${COLOR_RESET} - System Package Update"
            echo
            echo -e "${COLOR_YELLOW}DESCRIPTION:${COLOR_RESET}"
            echo "    Performs comprehensive system updates including:"
            echo "    • APT package list refresh"
            echo "    • Package upgrades with conflict resolution"
            echo "    • Removal of unnecessary packages"
            echo "    • Snap package updates"
            echo "    • System cleanup"
            echo
            echo -e "${COLOR_YELLOW}OPTIONS:${COLOR_RESET}"
            echo -e "    ${COLOR_CYAN}--no-snap${COLOR_RESET}     Skip snap package updates"
            echo -e "    ${COLOR_CYAN}--dry-run${COLOR_RESET}     Show what would be updated"
            echo -e "    ${COLOR_CYAN}--quiet${COLOR_RESET}       Minimize output"
            echo -e "    ${COLOR_CYAN}--verbose${COLOR_RESET}     Show detailed output"
            ;;
        *)
            show_help
            ;;
    esac
}
