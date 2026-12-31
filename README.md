# samm-linux

![License](https://img.shields.io/badge/License-MIT-yellow.svg)

An unofficial, clean-room Linux mod manager written in **H** for **Sonic Adventure DX** (Steam App ID `71250`) and **Sonic Adventure 2** (Steam App ID `213610`).

samm-linux reads and writes standard `mod.ini` and `*ModLoader.ini` layouts directly on Linux, without requiring a Windows desktop runtime inside Proton just to enable, reorder, or organize mods.

> **Disclaimer:** samm-linux is an unofficial fan-made utility. It is not affiliated with, sponsored by, or endorsed by SEGA or X-Hax. This repository ships no game assets, no trademarked logos, and no proprietary DLL files. You must provide your own legally owned game installations and mod loader files.

## Design Goals

- Written in pure H with zero `ptrace` attachment, zero memory injection, and zero game-code hooking.
- Discovers Steam library folders and Proton prefixes through standard XDG and `$HOME` paths without modifying Steam configuration files.
- Keeps mod load-order management, conflict detection, and profile persistence deterministic and INI-compatible.
- Prints Proton `WINEDLLOVERRIDES` guidance for the user to apply manually in Steam Launch Options.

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
