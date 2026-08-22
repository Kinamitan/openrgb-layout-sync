#!/usr/bin/env bash
# Install OpenRGB Layout Sync for the current user. No sudo is required.

set -euo pipefail

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

install -Dm755 "$SOURCE_DIR/openrgb-layout-sync" "$HOME/.local/bin/openrgb-layout-sync"
install -Dm644 "$SOURCE_DIR/openrgb-server.service" "$HOME/.config/systemd/user/openrgb-server.service"
install -Dm644 "$SOURCE_DIR/openrgb-layout-sync.service" "$HOME/.config/systemd/user/openrgb-layout-sync.service"

systemctl --user daemon-reload
systemctl --user enable --now openrgb-server.service
systemctl --user enable --now openrgb-layout-sync.service

printf '%s\n' 'Installed. Switch the keyboard layout once to apply its OpenRGB profile.'
