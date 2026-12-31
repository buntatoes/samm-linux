# samm-linux

![License](https://img.shields.io/badge/License-MIT-yellow.svg)

An unofficial, clean-room Linux mod manager written in **H** for **Sonic Adventure DX** (Steam App ID `71250`) and **Sonic Adventure 2** (Steam App ID `213610`).

samm-linux manages `mod.ini`, legacy `*ModLoader.ini`, and `mods/.modloader/profiles/` JSON layouts directly on Linux, without requiring a Windows desktop runtime inside Proton just to enable, reorder, or organize mods.

> **Disclaimer:** samm-linux is an unofficial fan-made utility. It is not affiliated with, sponsored by, or endorsed by SEGA or X-Hax. This repository ships no game assets, no trademarked logos, and no mod loader or proprietary DLL files. You must provide your own legally owned game installations.

## Design Goals

- Written in pure H with zero `ptrace` attachment and zero bundled third-party DLLs.
- Discovers Steam library folders and Proton prefixes through standard XDG and `$HOME` paths, reading `localconfig.vdf` read-only to check `WINEDLLOVERRIDES` without modifying Steam configuration files.
- Keeps mod load-order management, conflict detection, and profile persistence deterministic across `mods/.modloader/profiles/` JSON and legacy `*ModLoader.ini`.
- Supports explicit user-triggered installation, updates, and stock DLL restoration for the official X-Hax `sa2-mod-loader` and `sadx-mod-loader` releases (backing up stock `Data_DLL.dll` / `CHRMODELS.dll` before replacing them).
- Shows Proton `WINEDLLOVERRIDES` guidance (`DATA_DLL=n,b` for SA2, `CHRMODELS=n,b` for SADX) for the user to apply manually in Steam Launch Options.

## Install

With [Homebrew](https://brew.sh) (Linux):

```sh
brew tap buntatoes/tap
brew install buntatoes/tap/samm-linux
```

With `curl` (Linux):

```sh
curl -fsSL https://raw.githubusercontent.com/buntatoes/samm-linux/main/scripts/install.sh | sh
```

## Building & Testing

Requires the H compiler (`hlc`).

```sh
make build
make test
```

## Documentation

- [CHANGELOG.md](CHANGELOG.md) — release and change history
- [CONTRIBUTING.md](CONTRIBUTING.md) — contribution guidelines
- [SECURITY.md](SECURITY.md) — security scope and reporting
- [NOTICE](NOTICE) — attribution and disclaimer

## License

Licensed under the [MIT License](LICENSE).
