# zsh login profile kept minimal; primary shell is fish.
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh --shims)"
fi
