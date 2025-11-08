#!/bin/bash
set -euo pipefail

# Only run in Claude Code web environment
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "Setting up Android development environment for Pixel Dungeon..."

# Ensure gradlew is executable
chmod +x "$CLAUDE_PROJECT_DIR/gradlew"

# Download Gradle dependencies
# This will download Gradle distribution and Android SDK components
echo "Downloading Gradle and dependencies..."
cd "$CLAUDE_PROJECT_DIR"
./gradlew --version || echo "Gradle download initiated"

# Attempt to resolve dependencies
echo "Resolving Android dependencies..."
./gradlew dependencies --configuration implementation || echo "Dependencies will be downloaded on first build"

echo "Android development environment setup complete!"
