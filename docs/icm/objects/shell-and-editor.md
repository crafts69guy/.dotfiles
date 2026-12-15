---
type: object
cluster: workstation
universe: live
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
entity: ../../../.config
---

# Shell, editor, and terminal configuration

Each tool has a separate startup entry. Start with the entry for the tool
the task changes and follow its imports or runtime consumers.

## Sources

| Tool | Source |
| --- | --- |
| Fish | [Main config](../../../.config/fish/config.fish#L1), [startup snippets](../../../.config/fish/conf.d), and [autoloaded functions](../../../.config/fish/functions) |
| Zsh | [Environment](../../../.zshenv), [login](../../../.zprofile), and [interactive setup](../../../.zshrc) |
| Neovim | [Entry and profile selection](../../../.config/nvim/init.lua#L10), [settings](../../../.config/nvim/lua/config), and [plugins](../../../.config/nvim/lua/plugins) |
| tmux | [Entry and imports](../../../.config/tmux/tmux.conf#L64) and the [IDE layout script](../../../.scripts/ide#L2) |
| Git | [Main config and includes](../../../.gitconfig#L28) and [Git include files](../../../.config/git) |
| Rex | [Actions](../../../.config/rex/init.lua) and [worktree and popup usage](../../../.config/rex/README.md) |

## Change impact

Check [Stow](stow.md) when changing an installed path and [Hue](hue-theme.md)
when changing colors across applications. For Rex worktrees and Orc popups,
follow [the Rex guide](../../../.config/rex/README.md) into the Git workflow and
the dedicated [Neovim popup config](../../../.config/rex/orc-popup.lua).

## Check

Parse affected Fish files with `fish -n` and Zsh files with `zsh -n`. Load
affected editor or tmux settings in a test session. For Rex, run
`nvim --headless -u NONE -l .config/rex/integration-test.lua` and
`rex config check .config/rex/init.lua` from the repository root.
