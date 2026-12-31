# Changelog

All notable changes to samm-linux will be documented in this file.

## [Unreleased]

### Fixed
- Skipped hidden dot-directories (such as `mods/.modloader`) in `mods.scan_mods`, `mods.load_profile`, `mods.sync_loader_ini`, and `loader.sync_loader_profile_json` so loader metadata is never listed or synced as a mod.
- Replaced non-ASCII em-dash in the window title (and separator bullets in GUI labels) with ASCII so XFCE (`xfwm4` / X11 `XStoreName`) renders the title bar cleanly.
- Moved import modal button actions onto `GuiState.modal_action`, fixed `zenity` `--file-filter` formatting, added safe folder import (`archive.install_mod_folder`), added `Pick Folder` and `Open Mods` buttons inside the modal, and added an `Open Folder` toolbar button (`xdg-open` / `thunar`) that auto-creates the game's `mods/` directory if missing.

### Added
- Pure-H mod loader management (`src/loader.hln`, CLI `status` / `sync` / `install-loader` / `uninstall-loader`, GUI `Mod Loader & Steam Launch` section): inspects `mods/.modloader/<Loader>.dll` and stock `*_orig.dll` backups, reads Steam `userdata/*/config/localconfig.vdf` read-only to verify `WINEDLLOVERRIDES`, syncs `mods/.modloader/profiles/Profiles.json` and the active profile JSON (`EnabledMods`) alongside legacy `*ModLoader.ini` while preserving existing profile settings, and supports explicit user-triggered install/update/restore of upstream X-Hax `sa2-mod-loader` and `sadx-mod-loader` `.7z` releases (HTTPS-only `curl` + system `7z`, stock DLL backed up once).
- Set `app_id` (`"samm-linux"`) via `hlgui` `with_app_id` so X11 `WM_CLASS` and Wayland `xdg_toplevel.set_app_id` match `StartupWMClass=samm-linux` in `samm-linux.desktop` and display the taskbar icon on XFCE and other desktops.
- Safe `.7z` and `.rar` import via system `7z`/`7zz`/`7za`/`unrar` extracting into an isolated temp staging directory and copying through the symlink/bounds-checked folder importer (`src/archive.hln`, `src/cli.hln`, `src/gui.hln`); file picker now shows `.zip`, `.7z`, and `.rar` archives by default.
- Restored Sonic Adventure DX (`71250`) support alongside Sonic Adventure 2 (`213610`), with an `SA2` / `SADX` switcher in the GUI header.
- Overhauled `hlgui` desktop interface (`src/gui.hln`) with Speed Ring dark theme, mini Speed Ring emblem, 4-card KPI strip, live search and filter pills, custom canvas-drawn mod cards with inline `ON`/`OFF` and reorder controls, word-wrapped inspector, conflict highlight cards, in-app `.zip` installer modal, clipboard copy for Steam Launch Options, and toast notifications.
- Added `SA2ModLoader.ini` sync helpers (`read_loader_ini_mods`, `loader_ini_matches`, `sync_loader_ini`) preserving unrelated sections and keys (`src/mods.hln`).
- Added transparent vector Speed Ring icon (`assets/samm-linux.svg`) and updated `scripts/install.sh`.
- Removed Sonic Adventure DX (`71250`) support; `samm-linux` now targets Sonic Adventure 2 (`213610`) exclusively.
- Standalone `scripts/install.sh` (`curl` and `--local` installer) with binary, `.desktop` entry, and vector icon installation.
- Documented Homebrew (`buntatoes/tap/samm-linux`) and `curl` install commands in `README.md`.
- Initial project scaffolding, MIT license, notice, and repository docs.
- Core INI parser, writer, and case-insensitive lookup/update helpers (`src/ini.hln`).
- Steam library discovery and Proton prefix/launch-option hint helpers for Sonic Adventure 2 (`213610`) (`src/steam.hln`).
- Mod metadata parser, directory scanner, conflict detection, load-order manipulation, and INI profile persistence (`src/mods.hln`).
- Deterministic unit test suite (`tests/core_test.hln`).
