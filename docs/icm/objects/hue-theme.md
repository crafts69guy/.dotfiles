---
type: object
cluster: theme
universe: live
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
entity: ../../../.config/fish/functions/hue-theme.fish
---

# Hue theme integration

The Fish `hue-theme` command switches moods. The sibling Hue theme repo owns
generated palettes, while apps load them through integration files, caches,
or active links.

## Sources

- The [Fish switcher](../../../.config/fish/functions/hue-theme.fish#L1) writes the mood under the XDG state directory and refreshes tool settings.
- [Fish startup](../../../.config/fish/conf.d/00-hue-tide.fish#L7), [FZF](../../../.config/fish/conf.d/fzf.fish#L1), and [Neovim](../../../.config/nvim/lua/plugins/colorscheme.lua#L10) load theme data.
- [Lazygit](../../../.config/fish/functions/hue-theme.fish#L116) reads merged config through `LG_CONFIG_FILE`. [Delta](../../../.gitconfig#L54) reads a Git include. Active mood symlinks select their fragments.

## Change impact

A mood name or theme path can affect persisted mood, startup reload, FZF,
Neovim, tmux, and the active links or caches for Ghostty, bat, Lazygit, and
Delta. Check affected [tool startup files](shell-and-editor.md) and the
[theme sync process](../processes/sync-hue-themes.md).

## Check

Run `fish -n .config/fish/functions/hue-theme.fish` for switcher changes. Switch
a mood in a test environment and check both the current session and a fresh
shell. Use the relevant sync script's `--check` for generated copies.
