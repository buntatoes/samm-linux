# Changelog

All notable changes to samm-linux will be documented in this file.

## [Unreleased]

### Added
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
