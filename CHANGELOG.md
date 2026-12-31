# Changelog

All notable changes to samm-linux will be documented in this file.

## [Unreleased]

### Added
- Initial project scaffolding, MIT license, notice, and repository docs.
- Core INI parser, writer, and case-insensitive lookup/update helpers (`src/ini.hln`).
- Steam library discovery and Proton prefix/launch-option hint helpers for Sonic Adventure DX (`71250`) and Sonic Adventure 2 (`213610`) (`src/steam.hln`).
- Mod metadata parser, directory scanner, conflict detection, load-order manipulation, and INI profile persistence (`src/mods.hln`).
- Deterministic unit test suite (`tests/core_test.hln`).
