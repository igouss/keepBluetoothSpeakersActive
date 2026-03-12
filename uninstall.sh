#!/bin/bash
set -euo pipefail

BIN_DIR="$HOME/.local/bin"
SYSTEMD_DIR="$HOME/.config/systemd/user"

echo "Uninstalling keep-speakers-active..."

systemctl --user disable --now keep-speakers-active.timer 2>/dev/null || true
systemctl --user stop keep-speakers-active.service 2>/dev/null || true

rm -f "$SYSTEMD_DIR/keep-speakers-active.service"
rm -f "$SYSTEMD_DIR/keep-speakers-active.timer"
rm -f "$BIN_DIR/keep-speakers-active"

systemctl --user daemon-reload

echo "Done."
