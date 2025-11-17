# ==============================================================================
# build.sh (alternative build script)
# ==============================================================================
#!/bin/bash

set -e

PACKAGE_NAME="custom-apt-pack"
VERSION="1.0.0"
PACKAGE_FILE="${PACKAGE_NAME}_${VERSION}_all.deb"

echo "Building ${PACKAGE_FILE}..."

# Set permissions
chmod +x usr/bin/${PACKAGE_NAME}
find usr/share/${PACKAGE_NAME} -type f -name "*.sh" -exec chmod +x {} \;

# Build package
dpkg-deb --build --root-owner-group . ${PACKAGE_FILE}

echo "✓ Build complete: ${PACKAGE_FILE}"
echo
echo "To install, run:"
echo "  sudo dpkg -i ${PACKAGE_FILE}"
