#!/bin/bash
# Run setup.sh against the committed state of this checkout in a container
set -euo pipefail

cd "$(dirname "$0")"
podman run -it --rm \
  --privileged \
  --network host \
  -v "$PWD:/dotfiles:ro,z" \
  -e DOTFILES_REPO=/dotfiles \
  fedora:45 bash -c "
    dnf install -y git sudo
    git config --global --add safe.directory '*'
    bash /dotfiles/setup.sh
    bash
  "
