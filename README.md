# OpenRGB Layout Sync for KDE Plasma

[Русская версия](#русский) · [English version](#english)

## Русский

Автоматически загружает профиль подсветки OpenRGB при смене активной раскладки KDE Plasma. Сервер OpenRGB остаётся запущенным, поэтому переключение не ждёт повторного поиска устройств.

### Требования

- Linux с KDE Plasma и `systemd --user`;
- установленный OpenRGB, который уже умеет управлять вашими устройствами;
- `qdbus6` (обычно уже установлен вместе с KDE Plasma).

### Установка

```bash
git clone https://github.com/Kinamitan/openrgb-layout-sync.git
cd openrgb-layout-sync
bash install.sh
```

`sudo` не требуется. Установщик спросит, какой профиль OpenRGB должен загружаться для **первой** и **второй** раскладки KDE. По умолчанию это `Eng.orp` и `Rus.orp`.

Сначала создайте эти профили в OpenRGB и убедитесь, что они находятся в `~/.config/OpenRGB/`. Затем в настройках клавиатуры KDE расположите раскладки в том же порядке и включите политику переключения **«Глобально»**. После этого смена раскладки любым способом — например `Alt+Shift` или через значок в трее — меняет профиль подсветки.

### Изменить выбор позже

Настройки хранятся в `~/.config/openrgb-layout-sync.conf`:

```bash
LAYOUT_0_PROFILE=Eng.orp
LAYOUT_1_PROFILE=Rus.orp
```

Измените имена профилей, затем выполните:

```bash
systemctl --user restart openrgb-layout-sync.service
```

### Обновить цвет профиля

Достаточно сохранить новый профиль с тем же именем: новая версия применится при следующей смене раскладки.

### Диагностика

```bash
systemctl --user status openrgb-server.service openrgb-layout-sync.service
journalctl --user -u openrgb-server.service -u openrgb-layout-sync.service -n 100 --no-pager
```

## English

Automatically load an OpenRGB lighting profile whenever the active KDE Plasma keyboard layout changes. The OpenRGB server stays running, so switches do not wait for hardware detection.

### Requirements

- Linux with KDE Plasma and `systemd --user`;
- OpenRGB installed and able to control the RGB devices;
- `qdbus6`, normally included with KDE Plasma.

### Install

```bash
git clone https://github.com/Kinamitan/openrgb-layout-sync.git
cd openrgb-layout-sync
bash install.sh
```

No `sudo` is needed. The installer asks which OpenRGB profile should load for the **first** and **second** KDE layouts. The defaults are `Eng.orp` and `Rus.orp`.

Create those profiles in OpenRGB first and make sure they are in `~/.config/OpenRGB/`. In KDE keyboard settings, arrange layouts in the same order and use the **Global** switching policy. Any layout change—such as `Alt+Shift` or the tray widget—will then apply its lighting profile.

### Change the selection later

The mapping is stored in `~/.config/openrgb-layout-sync.conf`:

```bash
LAYOUT_0_PROFILE=Eng.orp
LAYOUT_1_PROFILE=Rus.orp
```

Edit the profile names, then run:

```bash
systemctl --user restart openrgb-layout-sync.service
```

### Update a profile

Save a new profile with the same name; it will be applied on the next layout switch.

### Troubleshooting

```bash
systemctl --user status openrgb-server.service openrgb-layout-sync.service
journalctl --user -u openrgb-server.service -u openrgb-layout-sync.service -n 100 --no-pager
```
