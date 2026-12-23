# CI MAC

Installs the Center Ice mod for NHL 24 on a Mac that plays the game with
[24mac](https://github.com/slewf00t/24mac).

**[Download CI-MAC.zip](https://github.com/slewf00t/ci-mac/releases/latest/download/CI-MAC.zip)**

This is an unofficial tool, not made by the mod's author, and not affiliated with EA or the NHL.
It contains **no game files and no mod files**: you need your own copy of both.

## What you need

- A Mac with Apple Silicon, macOS 14 or newer (24mac itself needs macOS 26).
- 24mac, set up with your NHL 24 game folder (CUSA37933 with the 1.60 update).
- The Center Ice mod download for PC, unzipped.
- Enough free space on the drive with your game (the app shows how much).

## Install

1. Unzip CI-MAC.zip. Quit the game.
2. For mod version 2026.12.22: double-click **Prepare CI Mod.command** and drag the mod's `.cimspkg`
   file into the window. It makes a second file ending in `Mac.cimspkg`.
3. If an older Center Ice mod is installed, open **Center Ice Installer**, choose your game folder and
   click **Uninstall**.
4. In the installer, choose the `Mac.cimspkg` file and your game folder, then click **Install**.

The first time you open either one, macOS may block it: open **System Settings > Privacy & Security**
and click **Open Anyway**.

## Uninstall

Choose the same game folder and click **Uninstall**. Keep the `_center_ice_backup` folder in your game
folder while the mod is installed.

## What the Mac version leaves out

Only the mod's game data is installed: rosters, ratings, headshots, goalie gear, uniforms and the score
clock. The PC version's gameplay tuning, launcher and emulator do not work with 24mac.

## Testing

The 2026.12.22 game files were checked against a 1.60 game folder. A full install of that version with
this package has not been tested yet. Back up anything you cannot replace.
