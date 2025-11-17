==============================================================================

# CHANGELOG.md

# ==============================================================================

# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Planned

- Add flatpak support
- Implement configuration file
- Add scheduled update checks
- Create GUI wrapper

## [1.0.0] - 2024-11-17

### Added

- Initial release of custom-apt-pack
- Automated APT package updates
- Snap package management
- Professional logging system with colors and timestamps
- Modular code architecture (utils and modules)
- Command-line options: --dry-run, --no-snap, --quiet, --verbose
- Environment variables: LOG_LEVEL, ENABLE_TIMESTAMPS
- System health checks (disk space, broken packages)
- Bash completion support
- Man page documentation
- Comprehensive error handling
- Build automation with Makefile
- MIT License
- Professional README and documentation

### Features

- **Update Command**: Full system update with APT and Snap
- **Logging**: Color-coded output with multiple log levels
- **Dry Run**: Preview updates without applying changes
- **Health Checks**: Automated system health monitoring
- **Completion**: Tab completion for commands and options
- **Documentation**: Full man page and inline help

### Technical

- Modular bash script architecture
- Follows Debian packaging standards
- Professional error handling with set -euo pipefail
- Configurable through environment variables
- Clean separation of concerns (logging, version, help, update)

## [0.1.0] - 2024-11-10

### Added

- Basic project structure
- Initial proof of concept

---

[Unreleased]: https://github.com/md-ahmad/custom-apt-pack/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/md-ahmad/custom-apt-pack/releases/tag/v1.0.0
[0.1.0]: https://github.com/md-ahmad/custom-apt-pack/releases/tag/v0.1.0
