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

`setup.sh` installs mise, places the dotfiles with chezmoi, and runs
`mise bootstrap`. Log out and back in when it finishes.

What gets installed is declared in
[bootstrap.toml](dot_config/mise/conf.d/bootstrap.toml) (packages, repositories,
timers) and [config.toml](dot_config/mise/config.toml) (development tools).

## Post-Setup Steps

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
cd ~/.local/share/chezmoi
bash ./test-chezmoi.sh
```

## Cheat Sheet

### chezmoi

```bash
# Edit files through chezmoi
chezmoi edit .bashrc

# Re-add directly edited files
chezmoi add .config/mise/config.toml

# Re-add All diff files
chezmoi diff
chezmoi re-add
```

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

> **Note:** After making these changes, always run:
>
> ```bash
> chezmoi re-add
> ```

### bash alias

```bash
# Reload shortcut
brc
```
