# kde-config-sync

A lightweight bash script + systemd units to keep KDE Plasma configuration in sync between two users on the same machine.

## How it works

A `systemd.path` unit watches both users' `~/.config` directories. When a change is detected, a oneshot service runs the sync script, which compares file timestamps and copies the newer version to the other user, then signals KDE to reload shortcuts.

## Files synced

- `~/.config/kglobalshortcutsrc`
- `~/.config/kdeglobals`
- `~/.config/plasmarc`
- `~/.config/kwinrc`
- `~/.config/plasma-org.kde.plasma.desktop-appletsrc`

## Installation

1. Edit `kde_sync.sh` and set `USER_A` and `USER_B`
2. Copy the script:
```bash
   sudo cp kde_sync.sh /usr/local/bin/kde_sync.sh
   sudo chmod +x /usr/local/bin/kde_sync.sh
```
3. Copy the systemd units:
```bash
   sudo cp kde-sync.path kde-sync.service /etc/systemd/system/
```
4. Edit `kde-sync.path` and replace `first_user` / `second_user` with your usernames
5. Enable and start:
```bash
   sudo systemctl daemon-reload
   sudo systemctl enable --now kde-sync.path
```

## Requirements

- systemd
- KDE Plasma
- Root access (required for cross-user file operations)

## License

MIT
