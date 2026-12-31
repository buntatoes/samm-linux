# Security Policy

## Scope

samm-linux manages local mod folders, profile JSON files under `mods/.modloader/profiles/`, and legacy INI files for user-owned game installs. It is designed to operate without:

- `ptrace` attachment or debugging hooks
- automatic modification of Steam configuration files (`localconfig.vdf` is read-only)
- silent or background network requests (mod loader downloads run only when triggered explicitly by the user via `install-loader` or the `Install Loader` button, using HTTPS-only `curl`)
- bundled third-party executables or proprietary DLLs

Profile names, game identifiers, and `Profiles.json` `Filename` entries are validated to reject path separators, `..` segments, and NUL bytes so profile reads and writes stay within the configured directory. Loader installs back up stock `Data_DLL.dll` / `CHRMODELS.dll` to `*_orig.dll` once and refuse to overwrite an existing backup on upgrade.

## Reporting a Vulnerability

Please report suspected security issues (such as path traversal, unsafe file writes, or unexpected command execution) privately through the repository's security advisory or private issue workflow rather than posting exploit details publicly. Include reproduction steps and affected version details where possible.
