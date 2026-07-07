# StayAwake

Keeps your Mac from sleeping while a build, deploy, or other long-running task is going. Two pieces:

- `stayawake` — a CLI wrapping `caffeinate`, with `start`/`stop`/`status` and an optional duration
- `menubar/` — a native Swift menu bar app that toggles the CLI on/off with a click

Both are macOS-only (`caffeinate` and `osascript`/AppKit don't exist elsewhere).

## Install

```bash
./install/install.sh --stayawake
```

This copies `stayawake` to `~/.local/bin/` and, if Xcode Command Line Tools are present (for `swiftc`), builds and installs the menu bar app to `~/Applications/StayAwake.app`. Launch it from Spotlight or `open ~/Applications/StayAwake.app`. It doesn't add itself to Login Items — do that yourself in System Settings > General > Login Items if you want it to start automatically.

To rebuild the app manually (e.g. after editing `menubar/main.swift`):

```bash
./tools/stayawake/menubar/build.sh                      # installs to ~/Applications/StayAwake.app
./tools/stayawake/menubar/build.sh /path/to/Custom.app   # or a custom destination
```

## CLI usage

```bash
stayawake start        # keep awake (display + idle + system sleep) until stopped
stayawake start 90      # keep awake for 90 minutes
stayawake start 2h      # or 2 hours, or 300s
stayawake stop
stayawake status
```

## Menu bar app

Click the menu bar icon (moon when off, cup when on) and choose "Keep Mac Awake" to toggle. The icon and checkmark reflect current state and poll every 5 seconds, so external `stayawake start`/`stop` calls (e.g. from a script) show up too.
