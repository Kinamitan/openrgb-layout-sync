#!/usr/bin/env bash
# Install OpenRGB Layout Sync for the current user. No sudo is required.

set -euo pipefail

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/openrgb-layout-sync.conf"

install -Dm755 "$SOURCE_DIR/openrgb-layout-sync" "$HOME/.local/bin/openrgb-layout-sync"
install -Dm644 "$SOURCE_DIR/openrgb-server.service" "$HOME/.config/systemd/user/openrgb-server.service"
install -Dm644 "$SOURCE_DIR/openrgb-layout-sync.service" "$HOME/.config/systemd/user/openrgb-layout-sync.service"

if [[ ! -e "$CONFIG_FILE" ]]; then
    read -r -p "OpenRGB profile for the first KDE layout [Eng.orp]: " LAYOUT_0_PROFILE
    read -r -p "OpenRGB profile for the second KDE layout [Rus.orp]: " LAYOUT_1_PROFILE
    LAYOUT_0_PROFILE="${LAYOUT_0_PROFILE:-Eng.orp}"
    LAYOUT_1_PROFILE="${LAYOUT_1_PROFILE:-Rus.orp}"

    install -Dm644 /dev/null "$CONFIG_FILE"
    {
        printf '# OpenRGB profile mapping for KDE keyboard layouts.\n'
        printf 'LAYOUT_0_PROFILE=%q\n' "$LAYOUT_0_PROFILE"
        printf 'LAYOUT_1_PROFILE=%q\n' "$LAYOUT_1_PROFILE"
    } > "$CONFIG_FILE"
else
    printf 'Keeping existing profile mapping: %s\n' "$CONFIG_FILE"
fi

systemctl --user daemon-reload
systemctl --user enable --now openrgb-server.service
systemctl --user enable --now openrgb-layout-sync.service

printf '%s\n' 'Installed. Switch the keyboard layout once to apply its OpenRGB profile.'
