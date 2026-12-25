# AGENTS.md

## Project
Personal Git configuration files and examples, kept under version control so they can be linked into a user's home directory.

## Commands
- Install configuration files: `make install`

## Validation
- Run `make -n install` to inspect the symlink commands without changing the home directory.
- The repository contains configuration files only; validate installation by reviewing the dry-run commands.

## Hard constraints (MUST / MUST NOT)
- MUST: keep environment-specific identity and configuration in the user's home directory; the tracked config includes `~/.gituser` and `~/.gitconfig_custom` for that purpose.
- MUST NOT: overwrite existing files when linking; preserve user configuration until the user handles any conflicts.
