#!/bin/bash
set -e

# Define variables
APP_NAME="Evoding"
REPO="Evoding/Evoding"

# Automatically fetch the latest release version tag from GitHub
VERSION=$(curl --silent "https://api.github.com/repos/$REPO/releases/latest" | grep '"tag_name":' | sed -E 's/.*"([^"]+)".*/\1/')
DOWNLOAD_URL="https://github.com/$REPO/releases/download/$VERSION/Evoding.dmg"
TMP_DMG="/tmp/Evoding_download.dmg"
MOUNT_DIR="/Volumes/Evoding_Installation"

echo "Fetching the latest version of $APP_NAME ($VERSION) from GitHub..."
curl -L -o "$TMP_DMG" "$DOWNLOAD_URL"

echo "Mounting the disk image..."
hdiutil attach "$TMP_DMG" -mountpoint "$MOUNT_DIR" -nobrowse -quiet

echo "Copying $APP_NAME to the Applications folder (requires administrator privileges)..."
sudo cp -R "$MOUNT_DIR/Evoding.app" /Applications/

echo "Removing macOS Gatekeeper quarantine attributes..."
sudo xattr -rd com.apple.quarantine /Applications/Evoding.app

echo "Cleaning up temporary files..."
hdiutil detach "$MOUNT_DIR" -quiet
rm "$TMP_DMG"

echo "✨ $APP_NAME has been successfully installed! You can now open it from your Applications folder or Launchpad."
