#!/bin/bash
# Build uvc-util for macOS
# https://github.com/jtfrey/uvc-util

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
BIN_DIR="$REPO_DIR/hammerspoon/bin"
BUILD_DIR="$REPO_DIR/.build"

echo "=== Building uvc-util ==="

# Check for Xcode CLI tools
if ! xcode-select -p &>/dev/null; then
    echo "Error: Xcode Command Line Tools required"
    echo "Install with: xcode-select --install"
    exit 1
fi

# Create build directory
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

# Clone if needed
if [ ! -d "uvc-util" ]; then
    echo "Cloning uvc-util..."
    git clone --depth 1 https://github.com/jtfrey/uvc-util.git
fi

cd uvc-util/src

# Build
echo "Compiling..."
gcc -o uvc-util \
    -framework IOKit \
    -framework Foundation \
    uvc-util.m \
    UVCController.m \
    UVCType.m \
    UVCValue.m

# Copy to bin
mkdir -p "$BIN_DIR"
cp uvc-util "$BIN_DIR/"

echo ""
echo "=== Build complete ==="
echo "Binary: $BIN_DIR/uvc-util"
echo ""
echo "Test with:"
echo "  $BIN_DIR/uvc-util --list-devices"
