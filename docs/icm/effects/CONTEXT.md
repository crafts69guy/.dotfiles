# Trace a dotfiles change

## Inputs

- Working: the requested behavior or paths in the proposed diff.
- Reference: [map contract](../CONTEXT.md).

## Process

| If the change touches | Read |
| --- | --- |
| A package path, Stow ignore rule, or bootstrap step | [Stow](../objects/stow.md) and [install dotfiles](../processes/install-dotfiles.md) |
| Shell startup, editor settings, tmux, Git, Rex, or worktrees | [Shell and editor](../objects/shell-and-editor.md) |
| An entry file, skill, shared rule, or MCP config | [Agent tooling](../objects/agent-tooling.md) and [Stow](../objects/stow.md) for installed paths |
| A Hue mood, generated theme, or theme link | [Hue theme](../objects/hue-theme.md) and [sync Hue themes](../processes/sync-hue-themes.md) |

Follow the selected card to its owning file and the consumers named there.
Check the installed link and any sibling checkout that references an affected
path when moving something.

## Outputs

The task's affected sources, consumers, and targeted checks. Update the table
when a new kind of change needs a route.

## Check

A reader selects a row from an example diff, opens the linked card, and
confirms it leads to the first consumer and a check for the proposed change.
