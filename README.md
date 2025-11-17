# ==============================================================================

# README.md

# ==============================================================================

# custom-apt-pack

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](https://github.com/md-ahmad/custom-apt-pack/releases)

A professional CLI tool for automated APT and Snap package management on Debian-based systems.

## ✨ Features

- 🚀 **Automated Updates**: Comprehensive APT and Snap package updates
- 🎨 **Professional Logging**: Colored output with timestamps and log levels
- 🔧 **Modular Design**: Clean, maintainable code architecture
- 🛡️ **Error Handling**: Robust error handling and validation
- 📊 **System Health**: Built-in system health checks
- 🏃‍♂️ **Dry Run Mode**: Preview changes before applying
- ⚙️ **Configurable**: Environment variables and command options
- 📖 **Man Pages**: Full manual page documentation
- 🔄 **Tab Completion**: Bash auto-completion support

## 📦 Installation

### Quick Install

```bash
# Download and install
wget https://github.com/md-ahmad/custom-apt-pack/releases/latest/download/custom-apt-pack_1.0.0_all.deb
sudo dpkg -i custom-apt-pack_1.0.0_all.deb
```

### Build from Source

```bash
# Clone repository
git clone https://github.com/md-ahmad/custom-apt-pack.git
cd custom-apt-pack

# Build using Makefile
make build

# Or use the build script
chmod +x build.sh
./build.sh

# Install
sudo dpkg -i custom-apt-pack_1.0.0_all.deb
```

## 🚀 Usage

### Basic Commands

```bash
# Update all packages (APT + Snap)
custom-apt-pack update

# Show help
custom-apt-pack help

# Show version
custom-apt-pack version
```

### Advanced Options

```bash
# Update only APT packages (skip snap)
custom-apt-pack update --no-snap

# Preview what would be updated
custom-apt-pack update --dry-run

# Quiet mode (minimal output)
custom-apt-pack update --quiet

# Verbose mode (detailed output)
custom-apt-pack update --verbose
```

### Environment Variables

```bash
# Set log level
export LOG_LEVEL=DEBUG
custom-apt-pack update

# Disable timestamps
export ENABLE_TIMESTAMPS=false
custom-apt-pack update
```

### Tab Completion

Tab completion is automatically enabled after installation:

```bash
custom-apt-pack <TAB><TAB>    # Shows available commands
custom-apt-pack update <TAB>  # Shows update options
```

## 📖 Documentation

View the manual page:

```bash
man custom-apt-pack
```

## 🏗️ Project Structure

```
custom-apt-pack/
├── DEBIAN/
│   └── control                 # Package metadata
├── usr/
│   ├── bin/
│   │   └── custom-apt-pack     # Main executable
│   └── share/
│       ├── custom-apt-pack/
│       │   ├── modules/
│       │   │   └── update.sh   # Update logic
│       │   └── utils/
│       │       ├── logger.sh   # Logging system
│       │       ├── version.sh  # Version management
│       │       └── help.sh     # Help system
│       ├── bash-completion/
│       │   └── completions/
│       │       └── custom-apt-pack  # Bash completion
│       └── man/
│           └── man1/
│               └── custom-apt-pack.1  # Manual page
├── .gitignore
├── Makefile
├── build.sh
├── LICENSE
└── README.md
```

## 🛠️ Development

### Building

```bash
# Using Makefile
make build      # Build package
make install    # Build and install
make uninstall  # Remove package
make clean      # Clean build artifacts

# Using build script
./build.sh
```

### Testing

```bash
# Test in dry-run mode
custom-apt-pack update --dry-run --verbose

# Test with debug logging
LOG_LEVEL=DEBUG custom-apt-pack update --dry-run
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Make your changes and test thoroughly
4. Commit your changes: `git commit -am 'Add feature'`
5. Push to the branch: `git push origin feature-name`
6. Submit a pull request

### Code Style

- Use 4 spaces for indentation
- Follow [Google's Shell Style Guide](https://google.github.io/styleguide/shellguide.html)
- Add comments for complex logic
- Test all changes before submitting

## 🐛 Troubleshooting

### Common Issues

**Colors not displaying:**

```bash
# Check if your terminal supports colors
echo -e "\033[1;32mGreen\033[0m"

# Try disabling timestamps
ENABLE_TIMESTAMPS=false custom-apt-pack update
```

**Permission denied:**

```bash
# Ensure scripts are executable
sudo chmod +x /usr/bin/custom-apt-pack
sudo find /usr/share/custom-apt-pack -type f -name "*.sh" -exec chmod +x {} \;
```

**Completion not working:**

```bash
# Reload bash completion
source /usr/share/bash-completion/completions/custom-apt-pack

# Or restart your shell
exec bash
```

## 📋 Requirements

- Debian-based Linux distribution (Ubuntu, Debian, Linux Mint, etc.)
- APT package manager (>= 1.0)
- Bash shell (>= 4.0)
- sudo privileges
- snapd (optional, for Snap support)

## 🔒 Security

- Never run as root user directly (use sudo instead)
- Review dry-run output before actual updates
- Keep the package updated for security patches

## 📊 Changelog

### v1.0.0 (2024-11-17)

- ✨ Initial release
- ✅ APT and Snap package management
- ✅ Professional logging system
- ✅ Modular architecture
- ✅ Comprehensive error handling
- ✅ Dry run mode
- ✅ System health checks
- ✅ Man page documentation
- ✅ Bash completion support

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Md Ahmad**

- GitHub: [@md-ahmad](https://github.com/md-ahmad)
- Email: your-email@example.com

## 🙏 Acknowledgments

- Inspired by professional APT and Snap management tools
- Built with love for the Linux community

## 📞 Support

- 🐛 **Report bugs**: [GitHub Issues](https://github.com/md-ahmad/custom-apt-pack/issues)
- 💬 **Discussions**: [GitHub Discussions](https://github.com/md-ahmad/custom-apt-pack/discussions)
- 📚 **Documentation**: [Wiki](https://github.com/md-ahmad/custom-apt-pack/wiki)
- ⭐ **Star the project** if you find it useful!

## 🗺️ Roadmap

- [ ] Add support for more package managers (flatpak, dnf)
- [ ] Implement configuration file support
- [ ] Add scheduled update checks
- [ ] Create GUI wrapper
- [ ] Multi-language support
- [ ] Package update notifications
- [ ] Rollback functionality

---

**Made with ❤️ for the Linux community**
