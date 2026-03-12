#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
SYSTEMD_DIR="$HOME/.config/systemd/user"

echo "Installing keep-speakers-active..."

mkdir -p "$BIN_DIR"
mkdir -p "$SYSTEMD_DIR"

cp "$SCRIPT_DIR/silence.sh" "$BIN_DIR/keep-speakers-active"
chmod +x "$BIN_DIR/keep-speakers-active"

cp "$SCRIPT_DIR/keep-speakers-active.service" "$SYSTEMD_DIR/"
cp "$SCRIPT_DIR/keep-speakers-active.timer" "$SYSTEMD_DIR/"

systemctl --user daemon-reload
systemctl --user enable --now keep-speakers-active.timer

echo "Done. Timer status:"
systemctl --user status keep-speakers-active.timer --no-pager
