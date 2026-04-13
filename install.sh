#!/usr/bin/env bash
# install.sh — Install or update the llm-wiki Claude skill
# Usage: curl -fsSL https://raw.githubusercontent.com/wl37/llm-wiki/main/install.sh | bash
set -euo pipefail

SKILL_NAME="llm-wiki"
REPO_URL="https://github.com/wl37/llm-wiki/archive/refs/heads/main.zip"

# Detect OS and set skills directory
if [[ "$OSTYPE" == "darwin"* ]]; then
    SKILLS_DIR="$HOME/Library/Application Support/Claude/user_skills"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    SKILLS_DIR="$HOME/.config/Claude/user_skills"
else
    echo "Unsupported OS. On Windows, use install.ps1 instead:"
    echo "  irm https://raw.githubusercontent.com/wl37/llm-wiki/main/install.ps1 | iex"
    exit 1
fi

INSTALL_DIR="$SKILLS_DIR/$SKILL_NAME"

echo "llm-wiki Claude Skill Installer"
echo "================================"

# Create skills directory if it doesn't exist
if [[ ! -d "$SKILLS_DIR" ]]; then
    echo "Creating skills directory: $SKILLS_DIR"
    mkdir -p "$SKILLS_DIR"
fi

# Handle existing installation
if [[ -d "$INSTALL_DIR" ]]; then
    echo "Updating existing installation at: $INSTALL_DIR"
    rm -rf "$INSTALL_DIR"
else
    echo "Installing to: $INSTALL_DIR"
fi

# Check for required tools
if ! command -v curl &>/dev/null; then
    echo "Error: curl is required but not installed."
    exit 1
fi
if ! command -v unzip &>/dev/null; then
    echo "Error: unzip is required but not installed."
    exit 1
fi

# Download and extract
TMP_DIR=$(mktemp -d)
TMP_ZIP="$TMP_DIR/llm-wiki.zip"

echo "Downloading..."
curl -fsSL "$REPO_URL" -o "$TMP_ZIP"

echo "Extracting..."
unzip -q "$TMP_ZIP" -d "$TMP_DIR"

# GitHub extracts to llm-wiki-main/; the skill lives in the llm-wiki/ subfolder
mv "$TMP_DIR/llm-wiki-main/llm-wiki" "$INSTALL_DIR"
rm -rf "$TMP_DIR"

echo ""
echo "Done! llm-wiki installed to:"
echo "  $INSTALL_DIR"
echo ""
echo "Next steps:"
echo "  1. Restart the Claude desktop app"
echo "  2. Enable your local MCP tool (Desktop Commander or Filesystem)"
echo "  3. Say 'wiki init /path/to/wiki \"Topic Name\"' to create your first wiki"
