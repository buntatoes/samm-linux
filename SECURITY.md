# Security Policy

## Scope

samm-linux manages local INI files, profile files, and mod directories for user-owned game installs. It is designed to operate without:

- `ptrace` attachment or debugging hooks
- external memory injection or binary patching
- automatic modification of Steam configuration files
- bundled third-party executables or proprietary DLLs

Profile names and game identifiers are validated to reject path separators, `..` segments, and NUL bytes so profile reads and writes stay within the configured profiles directory.

## Reporting a Vulnerability

Please report suspected security issues (such as path traversal, unsafe file writes, or unexpected command execution) privately through the repository's security advisory or private issue workflow rather than posting exploit details publicly. Include reproduction steps and affected version details where possible.
