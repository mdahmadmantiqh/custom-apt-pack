# ==============================================================================
# usr/share/custom-apt-pack/utils/logger.sh
# ==============================================================================
#!/bin/bash

# Logger utility for custom-apt-pack
# Provides colored logging functions with timestamps

# --- Color Constants ---
declare -r COLOR_RED='\033[1;31m'
declare -r COLOR_GREEN='\033[1;32m'
declare -r COLOR_YELLOW='\033[1;33m'
declare -r COLOR_BLUE='\033[1;34m'
declare -r COLOR_CYAN='\033[1;36m'
declare -r COLOR_WHITE='\033[1;37m'
declare -r COLOR_RESET='\033[0m'

# --- Log Level Constants ---
declare -r LOG_LEVEL_DEBUG=0
declare -r LOG_LEVEL_INFO=1
declare -r LOG_LEVEL_WARN=2
declare -r LOG_LEVEL_ERROR=3

# --- Global Variables ---
CURRENT_LOG_LEVEL=${LOG_LEVEL_INFO}
ENABLE_TIMESTAMPS=${ENABLE_TIMESTAMPS:-true}

# --- Initialize Logger ---
init_logger() {
    # Set log level from environment if available
    case "${LOG_LEVEL:-INFO}" in
        DEBUG) CURRENT_LOG_LEVEL=${LOG_LEVEL_DEBUG} ;;
        INFO)  CURRENT_LOG_LEVEL=${LOG_LEVEL_INFO} ;;
        WARN)  CURRENT_LOG_LEVEL=${LOG_LEVEL_WARN} ;;
        ERROR) CURRENT_LOG_LEVEL=${LOG_LEVEL_ERROR} ;;
    esac
}

# --- Get Timestamp ---
get_timestamp() {
    if [[ "${ENABLE_TIMESTAMPS}" == "true" ]]; then
        date '+%Y-%m-%d %H:%M:%S'
    fi
}

# --- Core Logging Function ---
_log() {
    local level="$1"
    local color="$2"
    local icon="$3"
    local message="$4"
    local level_num="$5"

    # Check if we should log this level
    if [[ ${level_num} -lt ${CURRENT_LOG_LEVEL} ]]; then
        return 0
    fi

    local timestamp=""
    if [[ "${ENABLE_TIMESTAMPS}" == "true" ]]; then
        timestamp="[$(get_timestamp)] "
    fi

    echo -e "${color}${icon} ${timestamp}${message}${COLOR_RESET}" >&2
}

# --- Public Logging Functions ---
log_debug() {
    _log "DEBUG" "${COLOR_WHITE}" "🔍" "$1" ${LOG_LEVEL_DEBUG}
}

log_info() {
    _log "INFO" "${COLOR_CYAN}" "➤" "$1" ${LOG_LEVEL_INFO}
}

log_success() {
    _log "SUCCESS" "${COLOR_GREEN}" "✔" "$1" ${LOG_LEVEL_INFO}
}

log_warn() {
    _log "WARN" "${COLOR_YELLOW}" "⚠" "$1" ${LOG_LEVEL_WARN}
}

log_error() {
    _log "ERROR" "${COLOR_RED}" "✖" "$1" ${LOG_LEVEL_ERROR}
}

# --- Progress Indicators ---
log_step() {
    local current="$1"
    local total="$2"
    local message="$3"
    _log "STEP" "${COLOR_BLUE}" "[$current/$total]" "$message" ${LOG_LEVEL_INFO}
}
