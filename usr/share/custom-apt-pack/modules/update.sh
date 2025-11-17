# ==============================================================================
# usr/share/custom-apt-pack/modules/update.sh
# ==============================================================================
#!/bin/bash

# Update module for custom-apt-pack
# Handles APT and Snap package updates

# --- Module Variables ---
SKIP_SNAP=false
DRY_RUN=false
VERBOSE=false
QUIET=false

# --- Parse Update Arguments ---
parse_update_args() {
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --no-snap)
                SKIP_SNAP=true
                shift
                ;;
            --dry-run|-d)
                DRY_RUN=true
                shift
                ;;
            --verbose|-V)
                VERBOSE=true
                shift
                ;;
            --quiet|-q)
                QUIET=true
                shift
                ;;
            --help|-h)
                show_command_help "update"
                exit 0
                ;;
            *)
                log_error "Unknown option: $1"
                show_command_help "update"
                exit 1
                ;;
        esac
    done

    # Set log level based on verbosity
    if [[ "$VERBOSE" == "true" ]]; then
        CURRENT_LOG_LEVEL=${LOG_LEVEL_DEBUG}
    elif [[ "$QUIET" == "true" ]]; then
        CURRENT_LOG_LEVEL=${LOG_LEVEL_ERROR}
    fi
}

# --- Execute Command with Options ---
execute_cmd() {
    local cmd="$1"
    local description="$2"
    
    if [[ "$DRY_RUN" == "true" ]]; then
        log_info "[DRY RUN] Would execute: $cmd"
        return 0
    fi
    
    log_debug "Executing: $cmd"
    
    if [[ "$QUIET" == "true" ]]; then
        eval "$cmd" >/dev/null 2>&1
    else
        eval "$cmd"
    fi
}

# --- Update APT Packages ---
update_apt_packages() {
    log_step "1" "4" "Updating APT package database"
    execute_cmd "sudo apt update" "Update package lists"
    
    log_step "2" "4" "Checking for upgradable packages"
    if [[ "$DRY_RUN" == "true" ]]; then
        log_info "Packages that would be upgraded:"
        apt list --upgradable 2>/dev/null | tail -n +2
    else
        local upgradable_count
        upgradable_count=$(apt list --upgradable 2>/dev/null | tail -n +2 | wc -l)
        
        if [[ "$upgradable_count" -gt 0 ]]; then
            log_info "Found $upgradable_count upgradable packages"
            if [[ "$VERBOSE" == "true" ]]; then
                apt list --upgradable 2>/dev/null | tail -n +2
            fi
        else
            log_success "All APT packages are up to date"
            return 0
        fi
    fi
    
    log_step "3" "4" "Upgrading packages"
    execute_cmd "sudo apt full-upgrade -y" "Upgrade packages"
    
    log_step "4" "4" "Cleaning up unused packages"
    execute_cmd "sudo apt autoremove --purge -y" "Remove unused packages"
    execute_cmd "sudo apt autoclean" "Clean package cache"
    
    log_success "APT package update completed"
}

# --- Update Snap Packages ---
update_snap_packages() {
    if [[ "$SKIP_SNAP" == "true" ]]; then
        log_info "Skipping snap updates (--no-snap specified)"
        return 0
    fi
    
    if ! command -v snap >/dev/null 2>&1; then
        log_warn "Snap is not installed, skipping snap updates"
        return 0
    fi
    
    log_info "Checking for snap updates"
    
    if [[ "$DRY_RUN" == "true" ]]; then
        log_info "Snaps that would be refreshed:"
        sudo snap refresh --list 2>/dev/null || log_info "No snap updates available"
    else
        local refresh_output
        refresh_output=$(sudo snap refresh --list 2>/dev/null || echo "")
        
        if [[ -n "$refresh_output" ]]; then
            log_info "Refreshing snap packages"
            execute_cmd "sudo snap refresh" "Refresh snap packages"
            log_success "Snap packages updated"
        else
            log_success "All snap packages are up to date"
        fi
    fi
}

# --- System Health Check ---
check_system_health() {
    log_info "Performing system health check"
    
    # Check disk space
    local root_usage
    root_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    if [[ -n "$root_usage" ]] && [[ "$root_usage" =~ ^[0-9]+$ ]]; then
        if [[ "$root_usage" -gt 90 ]]; then
            log_warn "Root filesystem is ${root_usage}% full"
        elif [[ "$root_usage" -gt 80 ]]; then
            log_warn "Root filesystem is ${root_usage}% full - consider cleanup"
        fi
    fi
    
    # Check for broken packages
    local broken_packages
    broken_packages=$(dpkg -l 2>/dev/null | grep -c "^rc" || echo "0")
    
    if [[ "$broken_packages" -gt 0 ]]; then
        log_warn "Found $broken_packages packages with residual config files"
        log_info "Run 'sudo apt purge \$(dpkg -l | awk '/^rc/ {print \$2}')' to clean them"
    fi
    
    log_success "System health check completed"
}

# --- Main Update Function ---
run_system_update() {
    # Parse arguments
    parse_update_args "$@"
    
    # Check dependencies
    if ! check_dependencies; then
        exit 1
    fi
    
    # Pre-flight checks
    if [[ "$EUID" -eq 0 ]]; then
        log_warn "Running as root - this is not recommended"
    fi
    
    # Start update process
    local start_time
    start_time=$(date +%s)
    
    log_info "Starting system update process"
    
    if [[ "$DRY_RUN" == "true" ]]; then
        log_warn "DRY RUN MODE - No actual changes will be made"
    fi
    
    # Update APT packages
    update_apt_packages
    
    # Update Snap packages
    update_snap_packages
    
    # System health check
    check_system_health
    
    # Summary
    local end_time duration
    end_time=$(date +%s)
    duration=$((end_time - start_time))
    
    log_success "System update completed in ${duration} seconds"
    
    if [[ "$DRY_RUN" == "false" ]]; then
        log_info "It's recommended to reboot if kernel updates were installed"
    fi
}
