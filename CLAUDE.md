# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with
code in this repository.

## Overview

Personal dotfiles for Fedora Linux. chezmoi places the files; mise installs the
development tools ([config.toml](dot_config/mise/config.toml)) and sets up the
machine ([bootstrap.toml](dot_config/mise/conf.d/bootstrap.toml)).

## Key Commands

```bash
# Edit and manage dotfiles
chezmoi edit .bashrc
chezmoi add .config/mise/config.toml  # Re-add manually edited files
chezmoi diff                          # View changes
chezmoi apply                         # Apply to home directory

# Add development tools via mise
mise use -g <tool-name>
# After adding tools, always run: chezmoi add .config/mise/config.toml

# Set up the machine from the applied mise config
mise bootstrap --dry-run
mise bootstrap

# Test the committed state in a container
bash ./test-chezmoi.sh
```

## Architecture

- `dot_config/mise/conf.d/bootstrap.toml`: Packages, dnf repositories, systemd
  user units, and the `bootstrap` task
- `dot_config/mise/tasks/setup/`: Setup that mise cannot declare. Runs on every
  `mise bootstrap`, so each script must be safe to repeat
- `dot_*`: Synced to home directory (dot_ prefix becomes .)
- `dot_claude/`: Claude Code settings and skills (pr-workflow)

## mise Version Policy

Version pinning strategy for tools in `dot_config/mise/config.toml`:

| Category          | Policy          | Examples                            |
| ----------------- | --------------- | ----------------------------------- |
| Language runtimes | Pin major.minor | `python`, `node`, `go`, `rust`      |
| CLI tools         | Use latest      | `chezmoi`, `uv`, `markdownlint-cli2`|

Notes:

- `uv`: Package manager tool. Safe to use latest as project dependencies are
  managed by `pyproject.toml` / `uv.lock`, not by uv version itself.

Review versions periodically when major releases occur.
