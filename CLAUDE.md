# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with
code in this repository.

## Overview

Personal dotfiles for Fedora Linux, managed by mise.

## Key Commands

```bash
# Files under home/ are symlinked, so edits in ~ show up here as a Git diff
mise dot status                       # Check for drift
mise dot add --group home ~/.foorc    # Start managing a file
mise dot apply                        # Apply after adding or merging files

# Add development tools
mise use -g <tool-name>

# Set up the machine
mise bootstrap --dry-run
mise bootstrap

# Test the committed state in a container
bash ./test-setup.sh
```

## Architecture

- `home/`: Linked to the same paths in `~`, file by file
- `home/.config/mise/`: The global mise config, linked as a whole
  - `config.toml`: Development tools
  - `conf.d/bootstrap.toml`: Packages, dnf repositories, systemd user units, and
    the `bootstrap` task
  - `conf.d/dotfiles.toml`: How `home/` is deployed
  - `tasks/setup/`: Setup that mise cannot declare. Runs on every
    `mise bootstrap`, so each script must be safe to repeat. `setup:ssh` asks for
    input, so it is run by hand
- `home/.claude/settings.json`: Merged into `~/.claude/settings.json`, not
  linked. Edit it here, then run `mise dot apply`

## mise Version Policy

Version pinning strategy for tools in `home/.config/mise/config.toml`:

| Category          | Policy          | Examples                       |
| ----------------- | --------------- | ------------------------------ |
| Language runtimes | Pin major.minor | `python`, `node`, `go`, `rust` |
| CLI tools         | Use latest      | `atuin`, `uv`                  |

Notes:

- `uv`: Package manager tool. Safe to use latest as project dependencies are
  managed by `pyproject.toml` / `uv.lock`, not by uv version itself.

Review versions periodically when major releases occur.
