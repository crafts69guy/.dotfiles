---
type: process
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
consumes:
  - ../objects/stow.md
  - ../objects/shell-and-editor.md
produces:
  - ../objects/stow.md
---

# Install dotfiles

The bootstrap script deploys this checkout and prepares local tool state.

## Inputs

- Working: the target machine's existing config paths and home links.
- Reference: [setup instructions](../../../README.md), [Stow settings](../../../.stowrc), and [bootstrap script](../../../stow_setup.sh).

## Process

1. From the repository root, review the Stow simulation in the [deployment card](../objects/stow.md).
2. For a requested install, run `./stow_setup.sh`. It restows the package, then checks that the [shared rule index](../../../stow_setup.sh#L8) is reachable.
3. The script [checks Hue copies and prepares local theme state](../../../stow_setup.sh#L11), then [runs Fish Tide setup](../../../stow_setup.sh#L50).

## Outputs

Stow links under home, plus the theme links, bat cache, and Fish Tide
settings that the bootstrap prepares when applicable.

## Check

Check the Stow plan for conflicts before applying. After an install, verify
`test -f ~/agent-rules/README.md` and inspect the expected home and XDG links.
Check the setup output for any Hue drift messages.
