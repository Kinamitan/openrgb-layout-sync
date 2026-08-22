# OpenRGB Layout Sync for KDE Plasma

Automatically load an OpenRGB lighting profile when the active KDE Plasma keyboard layout changes.

The default mapping is:

| Keyboard layout index | Profile |
| --- | --- |
| 0 (first layout) | `Eng.orp` |
| 1 (second layout) | `Rus.orp` |

The OpenRGB server stays running, so profile switches do not wait for hardware detection.

## Requirements

- Linux with KDE Plasma and `systemd --user`
- OpenRGB installed and able to control the RGB devices
- `qdbus6`, normally included with KDE Plasma

## Install

Clone the repository and run the installer:

```bash
git clone https://github.com/Kinamitan/openrgb-layout-sync.git
cd openrgb-layout-sync
bash install.sh
```

No `sudo` is needed.

## Configure profiles

1. In OpenRGB, configure the lighting for English and save it as `Eng.orp`.
2. Configure the lighting for Russian and save it as `Rus.orp`.
3. Confirm that the files are located in `~/.config/OpenRGB/`.
4. In KDE keyboard settings, set English as the first layout and Russian as the second.
5. Use the **Global** layout-switching policy.

Switching the layout with any method—such as `Alt+Shift` or the tray widget—then changes the lighting profile automatically.

## Other languages or profile names

Edit `~/.local/bin/openrgb-layout-sync` and replace the mapping in `load_profile`:

```bash
0) profile="Eng.orp" ;;
1) profile="Rus.orp" ;;
```

For example, change `Rus.orp` to `De.orp` for a German second layout. Restart afterward:

```bash
systemctl --user restart openrgb-layout-sync.service
```

## Update a profile

Saving a new `Eng.orp` or `Rus.orp` with the same name is enough. The new version is applied on the next layout change.

## Troubleshooting

Check both services:

```bash
systemctl --user status openrgb-server.service openrgb-layout-sync.service
```

See recent errors:

```bash
journalctl --user -u openrgb-server.service -u openrgb-layout-sync.service -n 100 --no-pager
```
