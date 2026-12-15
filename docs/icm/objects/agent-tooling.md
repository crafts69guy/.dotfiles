---
type: object
cluster: agent-tooling
universe: live
status: verified
verified_at: 2026-12-15
verified_revision: 4de55cd
entity: ../../../agent-rules/README.md
---

# Agent entries, skills, and shared rules

Claude and Codex discover different instruction files. Shared rules have a
stable home path so sessions in other checkouts can read the same references.

## Sources

- [Project entry](../../../AGENTS.md) and [Claude import](../../../CLAUDE.md) route dotfiles work.
- [Global Codex adapter](../../../.codex/AGENTS.md#L44) and [global Claude adapter](../../../.claude/CLAUDE.md#L41) point to the [shared rule index](../../../agent-rules/README.md#L7).
- Tool assets live in [Codex skills](../../../.codex/skills), [Claude commands and agents](../../../.claude), [OpenCode configuration](../../../.config/opencode), and [GitHub workflows](../../../.github/workflows). [Cursor](../../../.cursor/mcp.json) and [Copilot](../../../.copilot/mcp-config.json) have tool-specific MCP settings. Refer to the [ignore rules](../../../.gitignore#L158) for machine-local files.

## Change impact

For shared rule changes, check both global adapters and any skill using the
rule. For entry changes, check agent discovery and [Stow links](stow.md).
The sibling Hue theme checkout references `~/.dotfiles/CLAUDE.md`.

## Check

Follow links from both project entries. Use `test -f ~/agent-rules/README.md`
on a stowed machine. For adapter changes, check that the affected tool can
discover its entry from the intended working directory.
