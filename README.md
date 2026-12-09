Xav's Dotfiles
==============

My macOS setup: zsh + oh-my-zsh + spaceship prompt, git config, vim, and a Brewfile.
Inspired by [this article](https://dev.to/tgifelix/backup-your-dotfiles-with-version-control-239f).

Files here are copied from my machine by `backup_dotfiles.sh`: edit them in `$HOME`, not here.

| File | What |
|---|---|
| `.zshrc` | Shell setup: env, prompt, oh-my-zsh plugins, PATH |
| `.aliases.sh` | Aliases + `goodmorning` (update brew/mas/rustup/omz/gh, clean old Rust builds) |
| `.gitconfig` | Git defaults (rebase pulls, rerere, pruning, histogram diffs…) |
| `.vimrc` | Minimal vim |
| `Brewfile` | Everything installed via Homebrew / App Store / VS Code |
| `backup_dotfiles.sh` | Copies the files above here, commits and pushes |

Private files (not in this repo)
--------------------------------

Loaded if they exist, so identities and work stuff stay off GitHub:

- `~/.gitconfig.local`: `[user]` name and email
- `~/work.gitconfig`: overrides for repos under `~/dev/work/`
- `~/.aliases.local.sh`: machine/work-specific aliases

Install on a new Mac
--------------------

```sh
# Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile

# oh-my-zsh first: its installer replaces ~/.zshrc
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/install.sh)" "" --unattended
git clone https://github.com/ntnyq/omz-plugin-pnpm ~/.oh-my-zsh/custom/plugins/pnpm

# Dotfiles (overwrites existing ones)
git clone https://github.com/xavhan/dotfiles ~/dev/dotfiles
cd ~/dev/dotfiles
cp .zshrc .aliases.sh .gitconfig .vimrc Brewfile backup_dotfiles.sh ~/

# Apps and tools
brew bundle --file ~/Brewfile

# Identity
git config --file ~/.gitconfig.local user.name "Your Name"
git config --file ~/.gitconfig.local user.email "you@example.com"
```

Back up
-------

```sh
~/backup_dotfiles.sh ~/dev/dotfiles
```
