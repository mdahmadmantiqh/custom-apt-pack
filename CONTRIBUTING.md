# ==============================================================================

# CONTRIBUTING.md

# ==============================================================================

# Contributing to custom-apt-pack

Thank you for considering contributing to custom-apt-pack! This document provides guidelines for contributing to the project.

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Making Changes](#making-changes)
- [Testing](#testing)
- [Submitting Changes](#submitting-changes)
- [Style Guide](#style-guide)

## 🤝 Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help others learn and grow
- Maintain a welcoming environment

## 🚀 Getting Started

1. Fork the repository
2. Clone your fork:
   ```bash
   git clone https://github.com/your-username/custom-apt-pack.git
   cd custom-apt-pack
   ```
3. Add upstream remote:
   ```bash
   git remote add upstream https://github.com/md-ahmad/custom-apt-pack.git
   ```

## 💻 Development Setup

### Prerequisites

- Debian-based Linux system
- Bash 4.0+
- dpkg tools
- git

### Setting Up Development Environment

```bash
# Install development dependencies
sudo apt update
sudo apt install -y dpkg-dev debhelper bash-completion

# Make scripts executable
find usr/ -type f -exec chmod +x {} \;

# Test the package locally
./build.sh
sudo dpkg -i custom-apt-pack_1.0.0_all.deb
```

## 🔧 Making Changes

### Branch Naming

- Feature: `feature/description`
- Bug fix: `fix/description`
- Documentation: `docs/description`
- Refactor: `refactor/description`

### Commit Messages

Follow the conventional commits specification:

```
type(scope): subject

body (optional)

footer (optional)
```

Types:

- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting)
- `refactor`: Code refactoring
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

Example:

```
feat(update): add support for flatpak updates

- Implement flatpak detection
- Add --no-flatpak option
- Update documentation

Closes #42
```

## 🧪 Testing

### Manual Testing

```bash
# Test all commands
custom-apt-pack help
custom-apt-pack version
custom-apt-pack update --dry-run

# Test with different options
custom-apt-pack update --dry-run --verbose
custom-apt-pack update --dry-run --no-snap
custom-apt-pack update --dry-run --quiet

# Test environment variables
LOG_LEVEL=DEBUG custom-apt-pack update --dry-run
ENABLE_TIMESTAMPS=false custom-apt-pack update --dry-run

# Test completion
custom-apt-pack <TAB><TAB>
custom-apt-pack update <TAB>
```

### Testing Checklist

- [ ] All commands work correctly
- [ ] Options are properly parsed
- [ ] Colors display correctly
- [ ] Timestamps work as expected
- [ ] Error messages are clear
- [ ] Dry-run mode works
- [ ] Completion works
- [ ] Man page is accurate

## 📤 Submitting Changes

1. Update your fork:

   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. Push your changes:

   ```bash
   git push origin feature/your-feature
   ```

3. Create a Pull Request:
   - Use a clear, descriptive title
   - Describe what changes you made and why
   - Reference any related issues
   - Include screenshots for UI changes
   - Ensure all tests pass

### Pull Request Template

```markdown
## Description

Brief description of changes

## Type of Change

- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Code refactoring

## Testing

Describe how you tested these changes

## Checklist

- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] No new warnings generated
- [ ] Tests pass
```

## 📝 Style Guide

### Shell Script Style

```bash
# Use 4 spaces for indentation
if [[ condition ]]; then
    do_something
fi

# Use meaningful variable names
local package_count=0
readonly MAX_RETRIES=3

# Add comments for complex logic
# Calculate disk usage percentage
local disk_usage
disk_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Use functions for reusability
check_dependencies() {
    local missing_deps=()
    # Implementation
}

# Error handling
set -euo pipefail

# Use readonly for constants
readonly APP_NAME="custom-apt-pack"
readonly APP_VERSION="1.0.0"
```

### Documentation Style

- Use clear, concise language
- Include code examples
- Add screenshots where helpful
- Keep formatting consistent
- Update man pages for changes

### Commit Style

```bash
# Good commits
git commit -m "feat(logger): add support for log files"
git commit -m "fix(update): handle missing snap gracefully"
git commit -m "docs(readme): add troubleshooting section"

# Bad commits
git commit -m "fixed stuff"
git commit -m "updates"
git commit -m "WIP"
```

## 🔍 Code Review Process

1. Maintainers review all PRs
2. Feedback provided within 48 hours
3. Address review comments
4. Approved PRs merged to main
5. Contributors credited in changelog

## 📞 Getting Help

- Open an issue for questions
- Join discussions
- Check existing issues and PRs
- Read the documentation

## 🎉 Recognition

Contributors are recognized in:

- README.md contributors section
- CHANGELOG.md for each release
- Release notes
- Project documentation

Thank you for contributing! 🙌
