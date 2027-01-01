# Contributing to samm-linux

Thank you for contributing to samm-linux.

## Rules & Scope

- **Signed commits required:** All pull request commits must carry a GitHub-verified commit signature (SSH or GPG).
- Keep code clean-room and written in **H**.
- Do not submit game assets, proprietary DLLs, Steam SDK files, or trademarked logos.
- Do not add `ptrace` attachment, external memory injection, in-process hooking, or code that edits Steam's own configuration files.
- Use standard OS environment variables (`XDG_DATA_HOME`, `XDG_CONFIG_HOME`, `HOME`) instead of hardcoded user paths.
- Contributions are accepted under the [MIT License](LICENSE). By opening a pull request, you confirm your changes are original work (or properly attributed permissive-licensed code) that you have the right to submit under the MIT License.

## Testing

Before opening a pull request, verify both building and tests pass:

```sh
make build
make test
```

Add deterministic unit tests under `tests/` for any new parser, discovery, or mod-management behavior. Keep changes scoped and update `CHANGELOG.md` under `## [Unreleased]` when behavior changes.
