# OSRS RuneLite Quick Launcher (macOS, Linux & Windows)

A CLI utility to launch Old School RuneScape via RuneLite without going through the Jagex Launcher every time, while still supporting multiple characters on one Jagex account.

## Features

- One-command launch of RuneLite (skips Jagex Launcher)
- Per-character snapshots of launcher credentials
- Quickly switch between characters from the command line
- Option to load different RuneLite profiles (plugin/UI setups)
- Works on **macOS**, **Linux**, and **Windows** (Command Prompt or PowerShell)
- **No passwords stored** — only Jagex launcher tokens (revocable)

## How It Works

When you play OSRS through the Jagex Launcher, RuneLite stores a launcher token in:

- **macOS/Linux**: `~/.runelite/credentials.properties`
- **Windows**: `%USERPROFILE%\.runelite\credentials.properties`

This utility lets you save that token as a snapshot for each character you play. When you launch with a snapshot, it swaps in the correct token file and runs RuneLite directly.

## Installation

### Install via Makefile (only available on macOS and Linux - recommended)

Clone this repository:

```bash
git clone https://github.com/HenrykHaniewicz/osrs-quicklaunch.git
cd osrs-quicklaunch
```

Then run:

```bash
make install
```

### Manual install (required for Windows)

**macOS/Linux:**

```bash
sudo cp osrs /usr/local/bin/osrs
sudo chmod +x /usr/local/bin/osrs
```

Or change the install target directory to whatever you like.

**Windows:**

Copy `osrs.cmd` into a folder on your `PATH` (for example, `%USERPROFILE%\bin`), and ensure that folder is in your environment `PATH` variable.

## One-time RuneLite setup

Regardless of OS, you must enable insecure write credentials in RuneLite once:

**macOS/Linux:**

If RuneLite is installed at `/Applications/RuneLite.app`:

```bash
/Applications/RuneLite.app/Contents/MacOS/RuneLite --configure
```

**Windows:**

Locate `RuneLite.exe` (often in `%LOCALAPPDATA%\RuneLite\RuneLite.exe`) and run:

```shell
"path\to\RuneLite.exe" --configure
```

Then, in the 'client arguments' panel, paste the following into the box:

```bash
--insecure-write-credentials
```

Save, then play OSRS via the Jagex Launcher once for your current character.

## Usage

### First-time snapshot creation (per character)

1. In the Jagex Launcher, select your character and click Play.
2. Once RuneLite is open, save the credentials snapshot. `"CharacterLabel"` can be anything you like (e.g. `"Ironman"`, `"Main"`, etc.):

```bash
osrs --snapshot "CharacterLabel"
```

Repeat this process (logging in with Jagex Launcher until RuneLite is opened with your character and then snapshot) for each character you play.

### Launching

Launch RuneLite with current credentials (last used character):

```bash
osrs
```

Switch to a saved character and launch:

```bash
osrs -c "CharacterLabel"
```

List saved snapshots:

```bash
osrs --list
```

Use a RuneLite settings profile (if you have any saved):

```bash
osrs -p "ProfileName"
```

Pass extra arguments to RuneLite:

```bash
osrs -- --extra-flag
```

## Security

The utility stores launcher tokens locally in:

- macOS/Linux: `~/.runelite/credentials.<label>.properties`
- Windows: `%USERPROFILE%\.runelite\credentials.<label>.properties`

To revoke access: delete the snapshot file(s) and/or end sessions via your Jagex account management.

**No OSRS passwords are EVER stored**
