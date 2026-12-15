---
type: process
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
consumes:
  - ../objects/hue-theme.md
produces:
  - ../objects/hue-theme.md
---

# Sync Hue themes

The sync scripts compare or refresh installed copies of upstream generated
Hue themes.

## Inputs

- Working: the selected upstream Git ref and the installed theme copies for the affected tool.
- Reference: the scripts for [Ghostty](../../../.scripts/sync-hue-ghostty.sh), [bat](../../../.scripts/sync-hue-bat.sh), [Lazygit](../../../.scripts/sync-hue-lazygit.sh), and [Delta](../../../.scripts/sync-hue-delta.sh).

## Process

1. Run the relevant script from the repository root with `--check`. For example, run `.scripts/sync-hue-ghostty.sh --mood mua --check`. Each script defaults to upstream `main` and accepts `--ref`.
2. For a requested refresh, run that script with the same options and omit `--check`. It installs the fetched theme. The [bat script](../../../.scripts/sync-hue-bat.sh#L69) rebuilds the cache after changes. [Lazygit](../../../.scripts/sync-hue-lazygit.sh#L67) and [Delta](../../../.scripts/sync-hue-delta.sh#L70) make sure their active theme links exist after a refresh.

## Outputs

Theme files within the destination each script defines. Depending on the tool,
a refresh can also set up a current theme link or rebuild a cache.

## Check

Rerun the affected script with `--check` against the same ref and mood options.
Confirm its success and verify the installed theme path from the
[Hue integration card](../objects/hue-theme.md).
