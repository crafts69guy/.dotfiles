# Maintain the dotfiles System map

## Inputs

- Working: the task's target files and callers reached from [change impact](effects/CONTEXT.md).
- Reference: [development guidelines](_shared/development.md) and the task-specific rules from [agent-rules](../../agent-rules/README.md).
- Reference for map edits: the [object shelf](objects/CONTEXT.md), [process shelf](processes/CONTEXT.md), and [object](_templates/object.md) or [process](_templates/process.md) template.

Run commands and interpret paths in the project guides from the repository root.

## Process

1. From the [entry](AGENTS.md), read the relevant card and its source links. Follow another card when the change crosses into its area.
2. Keep behavior and values in the owning config or script. Update a card when a change affects a source path, a consumer, or the check it names.
3. Use kebab-case card filenames. An `object` describes a durable part of the system. A `process` describes a live workflow. Use `status: verified` with a source revision and date after checking citations, `stub` for planned coverage, or `stale` when a card needs rechecking.

## Outputs

The task produces a Git diff in the owning files. Update related cards with
the change and keep per-task evidence in the repo's Git-excluded scratch area.
Use the [shared rule index](../../agent-rules/README.md) and the project guides
linked from the [root entry](../../AGENTS.md) for stable instructions.

## Check

A reader starts at the root entry, opens a card, follows its links to the
owning sources and consumers, and checks the expected behavior using the card.
Run `git diff --check` and follow changed local links.

Stow and application lookup determine the positions of the root entries and
runtime files. The project map lives under `docs/icm/` and follows those paths.
Numbering appears in process steps because the shelves are browsed by task.
