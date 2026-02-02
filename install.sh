#!/usr/bin/env bash
set -euo pipefail

GITHUB_USER="yasinznl"
REPO="haproxy-manager"
BRANCH="main"

BIN_PATH="/usr/local/bin/haproxy-manager"

echo "INFO: Installing haproxy-manager..."

URL="https://raw.githubusercontent.com/${GITHUB_USER}/${REPO}/${BRANCH}/haproxy-manager"
echo "INFO: Downloading: $URL"

if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$BIN_PATH"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$BIN_PATH" "$URL"
else
  echo "ERROR: curl or wget is required."
  exit 1
fi

chmod +x "$BIN_PATH"

echo "OK: haproxy-manager installed successfully"
echo "Run with: sudo haproxy-manager"
