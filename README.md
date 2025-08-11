# OSRS RuneLite Quick Launcher (macOS)

A macOS CLI utility to launch Old School RuneScape via RuneLite without going through the Jagex Launcher every time, while still supporting multiple characters on one Jagex account.

## Features

- One-command launch of RuneLite (skips Jagex Launcher)
- Per-character snapshots of launcher credentials
- Quickly switch between characters from the command line
- Option to load different RuneLite profiles (plugin/UI setups)
- **No passwords stored** — only Jagex launcher tokens (revocable)

## How It Works

When you play OSRS through the Jagex Launcher, RuneLite stores a launcher token in `~/.runelite/credentials.properties`

This script lets you save that token as a snapshot for each character you play. When you launch with a snapshot, the script swaps in the correct token file and runs RuneLite directly.

## Installation

### Install via Makefile (recommended)

Clone this repository:

```bash
git clone https://github.com/HenrykHaniewicz/osrs-quicklaunch.git
cd osrs-quicklaunch
```

Install the script to `/usr/local/bin`

```bash
make install
```

You can now run `osrs` from anywhere in Terminal.


### Manual install

Save the osrs script into `/usr/local/bin` (or wherever your intended path is):

```bash
sudo cp osrs /usr/local/bin/osrs
sudo chmod +x /usr/local/bin/osrs
```

Ensure RuneLite is installed at `/Applications/RuneLite.app`. If it's not, edit the following command accordingly **and** you will have to change the `RUNELITE` variable in the main script.

One-time RuneLite setup:

```bash
/Applications/RuneLite.app/Contents/MacOS/RuneLite --configure
```

In the 'config window' panel, paste the following into the box:

```bash
--insecure-write-credentials
```

Save, then play OSRS via the Jagex Launcher once for your current character.


## Usage

### First-time snapshot creation (per character)

In the Jagex Launcher, select your character and click Play.

Once RuneLite is open, save the credentials snapshot. "CharacterLabel" can be anything you like (e.g. "Ironman", "Main", etc.):

```bash
osrs --snapshot "CharacterLabel"
```

Repeat this process for each character you play.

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

Pass extra arguments to RuneLite (I don't know what you'd use this for but I included it just incase):

```bash
osrs -- --extra-flag
```

## Security

The script stores launcher tokens locally in `~/.runelite/credentials.<label>.properties`.
To revoke access: delete the snapshot file(s) and/or end sessions via your Jagex account management
**No OSRS passwords are EVER stored**