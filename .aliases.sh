# Aliases & functions. Many build on oh-my-zsh's git plugin (gcmsg, gaa, gp, gd…).

# ─── Shell ───────────────────────────────────────────────────────────────────
alias reload="source $HOME/.zshrc"
alias c="clear"
alias r="clear && reload"
alias $=""  # lets you paste "$ cmd" snippets as-is

# ─── Edit config ─────────────────────────────────────────────────────────────
alias zshconfig="vim ~/.zshrc"
alias aliasconfig="vim ~/.aliases.sh"
alias gitconfig="vim ~/.gitconfig"
alias brewconfig="vim ~/Brewfile"

# ─── Daily maintenance ───────────────────────────────────────────────────────
goodmorning() {
  local d
  _gm() { print -P "\n%B%F{blue}==> $1%f%b"; }

  _gm brew
  HOMEBREW_NO_UPGRADE_AUTO_UPDATES_CASKS=1 brew upgrade --quiet --yes; brew autoremove; brew cleanup --prune=7

  _gm rust
  rustup update 2>&1 | grep -v '^info:\|unchanged'
  # Delete Rust target/ dirs under ~/dev with no build in 30 days
  for d in ~/dev/**/Cargo.toml(N:h); do
    [[ -d $d/target && ! -L $d/target && -z $(command find $d/target -maxdepth 2 -mtime -30 -print -quit) ]] &&
      { echo "rm $(du -sh $d/target)"; rm -rf $d/target; }
  done

  _gm "work repos"
  # Fast-forward each ~/dev/work repo's default branch, checked out or not
  local b; for d in ~/dev/work/*/.git(N/:h); do
    git -C $d remote get-url origin &>/dev/null || continue  # local-only repo
    b=$(git -C $d symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null); b=${b#origin/}; b=${b:-main}
    if [[ $(git -C $d branch --show-current) == $b ]]; then git -C $d pull -q --ff-only
    else git -C $d fetch -q origin $b:$b; fi && echo "✓ ${d:t} ($b)" || echo "✗ ${d:t} ($b)"
  done

  _gm oh-my-zsh
  "$ZSH/tools/upgrade.sh" -v minimal

  _gm gh
  gh extension upgrade --all 2>&1 | grep -v 'already up to date'

  _gm macOS
  softwareupdate --list 2>&1 | grep -v '^Software Update Tool\|^Finding available\|^$'

  unfunction _gm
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

# Diff against dev
alias gdd="gd dev"
alias gdpr="gdd --name-only | xargs code"

# ─── GitHub ──────────────────────────────────────────────────────────────────
alias gprfix="gaa && gcmsg 'fix: apply pr feedbacks' && gp"
alias pr_autosquash="gh pr merge --auto -s"
