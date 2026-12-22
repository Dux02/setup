#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGES=(git vim)

if command -v stow >/dev/null 2>&1; then
  echo "Using GNU Stow to link: ${PACKAGES[*]}"
  stow -d "$REPO_DIR" -t "$HOME" "${PACKAGES[@]}"
else
  echo "GNU Stow not found; creating symlinks directly..."
  for pkg in "${PACKAGES[@]}"; do
    for src in "$REPO_DIR/$pkg"/.*; do
      base="$(basename "$src")"
      [[ "$base" == "." || "$base" == ".." ]] && continue
      dest="$HOME/$base"
      if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo "Backing up existing $dest -> ${dest}.bak"
        mv "$dest" "${dest}.bak"
      fi
      ln -sfn "$src" "$dest"
      echo "Linked $dest -> $src"
    done
  done
fi

echo "Done!"
