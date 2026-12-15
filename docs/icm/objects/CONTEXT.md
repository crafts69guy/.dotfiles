# Maintain area cards

## Inputs

- Working: the scope and source links in the affected card.
- Reference: [map contract](../CONTEXT.md) and [object template](../_templates/object.md).

## Process

1. Find the owning source and first-order consumers.
2. Record evidence for live connections and the affected tool's check.
3. For a new card, copy the template and add routes to the [entry](../AGENTS.md) and [change impact](../effects/CONTEXT.md).

## Outputs

- [Stow](stow.md)
- [Shell and editor](shell-and-editor.md)
- [Agent tooling](agent-tooling.md)
- [Hue theme](hue-theme.md)

## Check

A reader follows each changed source link and verifies the named consumer and
check against the owning files.
