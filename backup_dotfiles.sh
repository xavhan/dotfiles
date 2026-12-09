#!/bin/bash
# Copy dotfiles from $HOME into the repo, then commit and push.
# Usage: ./backup_dotfiles.sh ~/dev/dotfiles
set -euo pipefail

DOTFILES_FOLDER="${1:?usage: $0 <dotfiles repo folder>}"
cd "$DOTFILES_FOLDER"

# cargo skipped: dump fails without a default rustup toolchain
brew bundle dump --force --file="$HOME/Brewfile" --tap --formula --cask --mas --vscode

# Private on purpose, never add: ~/.aliases.local.sh ~/.gitconfig.local
cp ~/.vimrc ~/.gitconfig ~/.zshrc ~/.aliases.sh ~/Brewfile ~/backup_dotfiles.sh .

if [[ -z $(git status --porcelain) ]]; then
  echo "Nothing to update"
  exit 0
fi

git add --all
git commit --quiet -m "Update: $(date +'%d-%m-%Y @ %T')"
git pull --rebase --quiet
git push --quiet
echo "Dotfiles updated on $(git config --get remote.origin.url)"
