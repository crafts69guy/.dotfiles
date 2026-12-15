# zsh kept minimal; primary shell is fish.
typeset -U path
mise_shims="${MISE_DATA_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/mise}/shims"
if [[ -d "$mise_shims" ]]; then
  path=("$mise_shims" "${path[@]}")
fi
unset mise_shims

if [[ $OSTYPE == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"
  path+=("$PNPM_HOME/bin")
fi
