#!/bin/bash
# Set up a fresh Fedora Workstation. Safe to run again.

set -euo pipefail

# A function, so that an incomplete download runs nothing
main() {
    # Another URL or a local path when testing
    local repo=${DOTFILES_REPO:-https://github.com/noppomario/dotfiles.git}

    sudo dnf install -y git dnf5-plugins
    sudo dnf copr enable -y jdxcode/mise
    sudo dnf install -y mise

    # Existing files that conflict, such as the default ~/.bashrc, are moved to
    # ~/.local/state/mise/dotfiles-backups
    mise bootstrap --yes --force-dotfiles \
        --from "$repo" --from-dir ~/Git/dotfiles --config-dir home/.config/mise

    echo "[SUCCESS] Setup completed. Log out and back in to finish."
}

main "$@"
