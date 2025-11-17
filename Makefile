# ==============================================================================
# Makefile (build automation)
# ==============================================================================
.PHONY: all build install uninstall clean help

PACKAGE_NAME = custom-apt-pack
VERSION = 1.0.0
PACKAGE_FILE = $(PACKAGE_NAME)_$(VERSION)_all.deb

all: build

build:
	@echo "Building $(PACKAGE_FILE)..."
	@chmod +x usr/bin/$(PACKAGE_NAME)
	@find usr/share/$(PACKAGE_NAME) -type f -name "*.sh" -exec chmod +x {} \;
	@dpkg-deb --build --root-owner-group . $(PACKAGE_FILE)
	@echo "✓ Build complete: $(PACKAGE_FILE)"

install: build
	@echo "Installing $(PACKAGE_NAME)..."
	@sudo dpkg -i $(PACKAGE_FILE)
	@echo "✓ Installation complete"

uninstall:
	@echo "Uninstalling $(PACKAGE_NAME)..."
	@sudo dpkg -r $(PACKAGE_NAME)
	@echo "✓ Uninstall complete"

clean:
	@echo "Cleaning build artifacts..."
	@rm -f $(PACKAGE_FILE)
	@rm -f *.buildinfo *.changes
	@echo "✓ Clean complete"

help:
	@echo "Available targets:"
	@echo "  build      - Build the .deb package"
	@echo "  install    - Build and install the package"
	@echo "  uninstall  - Remove the installed package"
	@echo "  clean      - Remove build artifacts"
	@echo "  help       - Show this help message"
