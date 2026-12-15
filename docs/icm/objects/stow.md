---
type: object
cluster: deployment
universe: live
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
entity: ../../../.stowrc
---

# Stow deployment

GNU Stow projects this checkout into the home directory. Tools discover their
config at home and under XDG paths, so a repo-side rename can break a link or a
script that reads a fixed path.

## Sources

- [Stow settings](../../../.stowrc#L1) set the package directory and target. [Stow exclusions](../../../.stow-local-ignore#L1) filter package paths.
- [Bootstrap](../../../stow_setup.sh#L5) restows the package, checks the shared rules, and runs setup checks.

## Change impact

Check installed names and existing links for each path change. The
[agent entries](agent-tooling.md) are read at their home paths, including
`~/AGENTS.md`, `~/CLAUDE.md`, `~/docs`, and `~/agent-rules`. The
[shell and editor tools](shell-and-editor.md) load through deployed paths too.

## Check

From the repository root, run
`stow --dir "$PWD" --target "$HOME" --simulate --verbose=2 .` and inspect planned
links and conflicts. Inspect changed destinations with `readlink` where links
already exist. See [install dotfiles](../processes/install-dotfiles.md) for the
bootstrap sequence.
