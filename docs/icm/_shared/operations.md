# Dotfiles operations guide

This file contains specific instructions for working with this dotfiles repository.

## Project Structure
- `.config/` - Application configurations (nvim, fish, tmux, etc.)
- `.scripts/` - Custom shell scripts
- `stow_setup.sh` - Main initialization script
- Configuration files: `.gitconfig`, `.zshrc`, `.czrc`

## Common Commands

### Dotfiles Management

From the repository root, use the [setup guide](../../../README.md) to preview,
install, or refresh links. `stow -D .` removes symlinks managed by this package.

### Development Workflow
```bash
# Check git status
git status

# Stage the files you intend to commit
git add -- path/to/changed-file

# Commit changes
git commit -m "description"

# Push to remote
git push origin production
```

### Testing Changes

Use the [area card](../AGENTS.md) for the tool you changed. After applying
Fish configuration, use `exec fish` to start a fresh shell.

## Inkdrop Note-Taking

- For Inkdrop note creation, Mermaid editing, note linking, organization, or MCP workflows, read `~/agent-rules/tools/inkdrop-v6/README.md` and then only the referenced rule files needed for the task.
- For cross-agent conventions beyond Inkdrop, use `~/agent-rules/README.md` as the shared routing index instead of duplicating rules in this file.

## Key Files to Monitor
- `.config/nvim/` - Neovim configuration
- `.config/fish/config.fish` - Fish shell configuration
- `.config/tmux/tmux.conf` - Tmux configuration
- `.gitconfig` - Git configuration

## Notes
- Main branch: `production`
- Uses GNU Stow for symlink management
- Fish shell with Tide prompt configured
- Neovim with LazyVim setup

## Codebase Search

Use `rg` and `rg --files` to find code and relevant files before editing.
