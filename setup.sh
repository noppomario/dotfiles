#!/bin/bash
# Set up a fresh Fedora Workstation. Safe to run again.

set -euo pipefail

# A function, so that an incomplete download runs nothing
main() {
    # A GitHub repository, or a local path when testing
    local repo=${DOTFILES_REPO:-noppomario/dotfiles}

    sudo dnf install -y git dnf5-plugins
    sudo dnf copr enable -y jdxcode/mise
    sudo dnf install -y mise

    # Place the dotfiles, including the mise config, then set up the machine from it
    mise exec chezmoi@latest -- chezmoi init --apply "$repo"
    mise bootstrap --yes

    echo "[SUCCESS] Setup completed. Log out and back in to finish."
}

main "$@"
