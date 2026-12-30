# dotfiles

Personal dotfiles for Fedora Linux

## Notes

- This setup is for Fedora Linux only.
- Administrator privileges are required.
- A stable internet connection is required.

## Setup

```bash
curl -fsSL \
  https://raw.githubusercontent.com/noppomario/dotfiles/main/setup.sh | bash
```

`setup.sh` installs mise, clones this repository to `~/Git/dotfiles`, and runs
`mise bootstrap`. Log out and back in when it finishes. Existing files that
conflict are moved to `~/.local/state/mise/dotfiles-backups`.

What gets installed is declared in
[bootstrap.toml](home/.config/mise/conf.d/bootstrap.toml) (packages, repositories,
timers) and [config.toml](home/.config/mise/config.toml) (development tools).

## Post-Setup Steps

### SSH Setup

```bash
mise run setup:ssh
```

Creates a key for this machine, asks for the Mac mini's host and user names, and
prints the public key. Existing keys and host entries stay as they are. Add the
public key to `~/.ssh/authorized_keys` on the Mac mini, then run `ssh mac-mini`
once to accept its host key.

### OneDrive Setup

After installation, manually configure OneDrive:

1. Run: `onedrive`
2. Follow the authentication prompts
3. Run: `mkdir -p ~/OneDrive`
4. Run: `onedrive --sync`
5. Run: `systemctl --user start onedrive.service` (will auto-start on next boot)

### English Folders

Japanese folders are automatically converted to English. Old Japanese folders can
be manually deleted if needed.

## Testing

Runs `setup.sh` on the committed state of this checkout in a Fedora container.
Steps that need a desktop session fail there.

```bash
cd ~/Git/dotfiles
bash ./test-setup.sh
```

## Cheat Sheet

### Dotfiles

Files under `home/` are linked to the same paths in `~`. Edit them in place,
then commit in `~/Git/dotfiles`.

```bash
mise dot status                       # Check for drift
mise dot add --group home ~/.foorc    # Start managing a file
mise dot apply                        # Apply after adding or merging files
```

`~/.claude/settings.json` is merged instead: edit
`home/.claude/settings.json`, then run `mise dot apply`.

### mise

```bash
# Apply changes to the machine setup
mise bootstrap --dry-run
mise bootstrap
```

```bash
# Add new dependency (install and use immediately / latest version)
mise use -g go
```

```bash
# For go install
mise use -g go:github.com/wailsapp/wails/v2/cmd/wails@latest

# For npm install
mise use -g npm:prettier

# For **uv** install
mise use -g pipx:<tool>
```

### bash alias

```bash
# Reload shortcut
brc
```
