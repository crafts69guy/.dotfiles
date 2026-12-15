# Maintain dotfiles process cards

## Inputs

- Working: the affected workflow and the entry points in its process card.
- Reference: [map contract](../CONTEXT.md) and [process template](../_templates/process.md).

## Process

1. Trace the workflow from its entry point to the files or state it changes.
2. Capture the executable steps and a check for the result.
3. For a new workflow, copy the template and add routes to the [entry](../AGENTS.md) and [change impact](../effects/CONTEXT.md).

## Outputs

- [Install dotfiles](install-dotfiles.md)
- [Sync Hue themes](sync-hue-themes.md)

## Check

A reader walks the ordered steps and verifies commands, side effects, and
checks against their sources.
