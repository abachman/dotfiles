# mise: brew install mise
eval "$(mise activate zsh --shims)"

# brew install zoxide
eval "$(zoxide init zsh)"

# fzf: brew install fzf
eval "$(fzf --zsh)"

# rustup: https://rustup.rs/
. "$HOME/.cargo/env"

# personal bin dirs
path=(
  "$HOME/.local/bin"
  "$HOME/workspace/dotfiles/bin"
  "/opt/homebrew/opt/postgresql@18/bin"
  "${path[@]}"
)

# don't need to navigate to ~/ to cd into Downloads, etc.
export CDPATH=".:$HOME:$HOME/workspace"

zsh-completions() {
  for command completion in ${(kv)_comps:#-*(-|-,*)}
  do
      printf "%-32s %s\n" $command $completion
  done | sort
}

miseup() {
  brew upgrade mise
}
