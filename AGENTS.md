# AGENTS.md

## Project
Personal Git configuration files and examples, kept under version control so they can be linked into a user's home directory.

## Commands
- Install configuration files: `make install` (runs [`dot link`](https://github.com/yantonov/dot) from `src/`)

## Validation
- Run `cd src && dot --dry-run link` to see what would be linked or backed up without changing the home directory.
- Run `cd src && dot check` to verify the installed links.
- The repository contains configuration files only; validate installation by reviewing the dry-run output.

## Hard constraints (MUST / MUST NOT)
- MUST: keep environment-specific identity and configuration in the user's home directory; the tracked config includes `~/.gituser` and `~/.gitconfig_custom` for that purpose.
- MUST: create symlinks with `dot`, not by hand with `ln`.
- MUST NOT: discard existing files when linking; `dot link` replaces a conflicting file with the link and keeps its content in `<file>.bak.<timestamp>`. Leave those backups for the user to handle.
