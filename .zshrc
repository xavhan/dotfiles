# ─── Environment ─────────────────────────────────────────────────────────────
export LANG=en_US.UTF-8
export LESS="-RFX"
export PRETTIER_EXPERIMENTAL_CLI=1
HISTORY_IGNORE="(ls|cd|pwd|exit|cd ..|..|...)"

# ─── Prompt ──────────────────────────────────────────────────────────────────
source /opt/homebrew/opt/spaceship/spaceship.zsh

# ─── oh-my-zsh ───────────────────────────────────────────────────────────────
export ZSH=$HOME/.oh-my-zsh
plugins=(brew direnv gh git macos pnpm web-search z)
source $ZSH/oh-my-zsh.sh

# ─── PATH ────────────────────────────────────────────────────────────────────
export PNPM_HOME="$HOME/Library/pnpm"
export PATH="$HOME/.local/bin:$PNPM_HOME:/usr/local/bin:$PATH:$HOME/.rvm/bin"
[[ -f ~/.moon/bin/env ]] && . ~/.moon/bin/env
eval "$(fnm env --use-on-cd --shell zsh)"

# ─── Aliases ─────────────────────────────────────────────────────────────────
source ~/.aliases.sh
[[ -f ~/.aliases.local.sh ]] && source ~/.aliases.local.sh  # private, not in dotfiles
