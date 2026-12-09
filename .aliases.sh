# Aliases & functions. Many build on oh-my-zsh's git plugin (gcmsg, gaa, gp, gd…).

# ─── Shell ───────────────────────────────────────────────────────────────────
alias reload="source $HOME/.zshrc"
alias c="clear"
alias r="clear && reload"
alias t="task"
alias $=""  # lets you paste "$ cmd" snippets as-is

# ─── Edit config ─────────────────────────────────────────────────────────────
alias zshconfig="vim ~/.zshrc"
alias aliasconfig="vim ~/.aliases.sh"
alias gitconfig="vim ~/.gitconfig"
alias brewconfig="vim ~/Brewfile"

# ─── Daily maintenance ───────────────────────────────────────────────────────
unalias goodmorning 2>/dev/null  # an old alias in open shells would break reload
goodmorning() {
  brew upgrade --yes --greedy-auto-updates; brew autoremove; brew cleanup --prune=7
  mas upgrade
  rustup update

  # Delete Rust target/ dirs under ~/dev with no build in 30 days
  local d; for d in ~/dev/**/Cargo.toml(N:h); do
    [[ -d $d/target && ! -L $d/target && -z $(command find $d/target -maxdepth 2 -mtime -30 -print -quit) ]] &&
      { echo "rm $(du -sh $d/target)"; rm -rf $d/target; }
  done

  "$ZSH/tools/upgrade.sh"
  gh extension upgrade --all
  softwareupdate --list
}

# ─── Git ─────────────────────────────────────────────────────────────────────
alias gst="git status -sb"
alias gpub='git push --set-upstream origin $(git_current_branch)'
alias gmc="git merge --continue"
alias gres="git diff --name-only --diff-filter=U | uniq | xargs code"  # open conflicts
alias grpa="git reset --patch"
alias gcopa="git checkout --patch"
alias grhh1="git reset HEAD~1 --hard"
alias gbD-="git branch -D @{-1}"  # delete previous branch
alias gbclean='git fetch -p && git branch -vv | awk "/: gone]/{print \$1}" | xargs git branch -D'

# Commits
alias gfix="gcmsg 'fix: -'"
alias gcblank='git commit -m "empty commit" --allow-empty'
alias gempty="gcmsg 'trigger deploy' --allow-empty"

# Diff against dev
alias gdd="gd dev"
alias gdpr="gdd --name-only | xargs code"

# ─── GitHub ──────────────────────────────────────────────────────────────────
alias gprfix="gaa && gcmsg 'fix: apply pr feedbacks' && gp"
alias pr_autosquash="gh pr merge --auto -s"
