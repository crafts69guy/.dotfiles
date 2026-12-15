![dotfiles Neovim desktop](./images/dotfiles_neovim_desktop.png)

**Warning**: Don’t blindly use my settings unless you know what that entails. Use at your own risk!

## **📌 Contents**

- **Tmux** – Minimal terminal multiplexer configuration
- **Neovim** – Custom plugins, keybindings, and themes (LazyVim)
- **Hue Theme** – Custom Huế-inspired theme system across Fish/Tide, Ghostty, tmux, and Neovim
- **Git** – [Project navigation, worktrees, and code review](#git-workflow)
- **Karabiner** – Custom key mappings with Fn (Hyper) key
- **Fish Shell** – Enhanced terminal experience with Tide prompt
- **FZF** – Fuzzy finder with fd, ripgrep, bat integration
- **Agent Rules** – Shared rule packs for Claude, Codex, Inkdrop, and stack-specific workflows
- **GNU Stow** – Simple dotfiles management
- **Lint and format** – [Repository checks](#repository-checks)

---

## **🚀 Setting Up a New Machine with This Repo**

This repository uses **GNU Stow** to manage dotfiles efficiently with symlinks. Follow these steps to set up your new machine:

### **1. Install Required Packages**

#### **Install Stow & Essential Tools**

**macOS:**

```sh
brew install stow git fish tmux neovim fd ripgrep bat eza fzf
```

**Linux (Debian/Ubuntu):**

```sh
sudo apt update && sudo apt install stow git fish tmux neovim
```

**Linux (Arch):**

```sh
sudo pacman -S stow git fish tmux neovim
```

Check `nvim --version` against the Neovim requirements below before opening
this configuration. Some package repositories ship older builds.

#### Fish plugins and Tide

![Tide-Configuration-Wizard](./images/tide_configuration_wizard.webp)

The Fish configuration includes Fisher and Tide. Stow links them into Fish's
config directory, and `stow_setup.sh` applies the Tide prompt preset.

Fish loads the Tide colors from the Hue theme checkout. The default location is
`~/Developments/github.com/crafts69guy/hue-theme`. If you cloned Hue elsewhere,
set its path from Fish and restart the shell with `exec fish`.

```fish
set -Ux HUE_THEME_HOME /path/to/hue-theme
```

#### Hue theme switcher

Use the Fish command below to switch the Hue mood across Fish/Tide, tmux,
Ghostty, Neovim, bat, lazygit, delta, and FZF:

```fish
hue-theme mua
hue-theme huong
hue-theme cung
```

The command stores the active mood under `$XDG_STATE_HOME/hue-theme/current`,
with `~/.local/state` as the default state directory. This repo owns the
switcher and app integration. The [theme sync guide](docs/icm/processes/sync-hue-themes.md)
covers local copies for Ghostty, bat, Lazygit, and Delta.

### **2. Clone This Repository**

```sh
git clone https://github.com/crafts69guy/.dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### **3. Apply Dotfiles Using Stow**

From the repo root, preview the links, then run the bootstrap script to apply them.

```sh
stow --simulate --verbose .
./stow_setup.sh
```

To manage symlinks directly, use `stow -v .` for first install and `stow -Rv .`
to refresh an existing install. Stow treats the checkout as one package.

### **4. Restart Your Shell** (_optional_)

```sh
exec fish  # or exec zsh
```

### **5. Verify the Setup** (_optional_)

Check the Fish config, Neovim binary, and shared rule link.

```fish
fish -n ~/.config/fish/config.fish
nvim --version
test -f ~/agent-rules/README.md && echo "Agent rules linked"
```

---

## **🤖 Agent Rules**

This repo includes shared rule packs under `agent-rules/` for multi-agent workflows. `CLAUDE.md`, `AGENTS.md`, and Codex skills should stay thin and route agents to these shared rules instead of duplicating long policies.

Key entry points:

- [ICM workspace](docs/icm/AGENTS.md) – Task routes and verification for changes to this repo
- [Shared rule index](agent-rules/README.md) – Cross-agent routing
- [Shared rules](agent-rules/shared) – Markdown and research citations
- [Inkdrop v6](agent-rules/tools/inkdrop-v6/README.md) – Note-taking, Mermaid, links, organization, and MCP token workflow
- [Stack rules](agent-rules/stacks) – Domain-specific guidance

After stowing this repo, agents can resolve the shared rules from `~/agent-rules/...`.

## Repository checks

Run these from the repository root. GNU Make, Git, Bash, Fish, and Zsh are required. On
macOS, install the remaining tools with `brew install shellcheck shfmt lua stylua actionlint`.

```fish
make lint
make fmt-check
make fmt
```

`make lint` checks Fish, Bash, Zsh, Lua, GitHub Actions workflows, and Git diff
whitespace. `make fmt-check` reports formatting changes and `make fmt` applies
them to tracked Fish and Bash scripts and Lua files for Neovim and Rex. Vendored Fish plugins
and generated completions are syntax-checked and excluded from formatting.

---

## **🐚 Tmux**

`.config/tmux/tmux.conf` provides a minimal multiplexer setup with `ctrl+t`
as the prefix, vi-style copy mode, and the `tpm`/`tmux-summarize` plugins.

---

## **🚀 Karabiner Element Application**

I use Karabiner to customize keyboard mappings for Vim efficiency.

### **Installation**

```sh
brew install --cask karabiner-elements
```

### **Custom Mappings**

**Vim Efficiency:**

- `Caps Lock` → `Left Control`
- `Ctrl + [` → `Escape`
- `Fn + h/j/k/l` → Arrow keys

Search in the registry:

- [Vim style escape key mapping](https://ke-complex-modifications.pqrs.org/?q=escape%20to%20ctrl%20%2B%20%5B)
- [Vim style arrows](https://ke-complex-modifications.pqrs.org/?q=vim%20style%20arrows)

![karabiner screenshot simple](./images/karabiner_simp.png)
![karabiner screenshot complex](./images/karabiner_complex.png)

## **🔍 FZF Setup**

Comprehensive fuzzy finder integration with modern CLI tools, based on [official fzf documentation](https://github.com/junegunn/fzf).

### **Dependencies**

```sh
brew install fzf fd ripgrep bat eza ghq
```

### **Features**

- **fd** – Fast file/directory search (replaces find)
- **ripgrep** – Fast text search with live reload
- **bat** – Syntax-highlighted file previews
- **eza** – Modern ls with tree view for directories
- **Hue colors** from the active Tide palette, shared across running Fish shells
- **ghq** – Project management

### **Configuration Files**

- `.config/fish/conf.d/fzf.fish` – FZF environment variables
- `.config/fish/functions/fzf_*.fish` – Individual workflow functions

---

## **🛠 Neovim Setup**

![Lazy.nvim plugin manager with the Hue Neovim theme](./images/neovim_lazy_plugins.png)

### **Requirements**

- Neovim >= **0.12.0** with **LuaJIT** for the pinned Treesitter plugin
- Git >= **2.19.0**
- [LazyVim](https://www.lazyvim.org/)
- A [Nerd Font](https://www.nerdfonts.com/) (v3.0+ for icons)
- [lazygit](https://github.com/jesseduffield/lazygit) (optional)
- A **C** compiler, `curl`, `tar`, and `tree-sitter` CLI >= **0.26.1** for `nvim-treesitter`
- [Snacks.nvim picker](https://github.com/folke/snacks.nvim) dependencies:
  - **Live grep**: [ripgrep](https://github.com/BurntSushi/ripgrep)
  - **Find files**: [fd](https://github.com/sharkdp/fd)
- Supported Terminals:
  - [Ghostty](https://ghostty.org) (primary, with Hue themes installed by the theme sync script)
  - [Kitty](https://github.com/kovidgoyal/kitty)
  - [WezTerm](https://github.com/wez/wezterm)
  - [Alacritty](https://github.com/alacritty/alacritty)
- Colorscheme: [hue-nvim](https://github.com/crafts69guy/hue-theme) — the same
  Hue Tide mood system used across Fish/Tide, Ghostty, and tmux (see
  the Hue theme switcher above)
- Plugin versions are pinned in the [Lazy lockfile](.config/nvim/lazy-lock.json) and should be
  committed whenever Lazy updates the lockfile.

### Search shortcuts

- `;F` finds files in Neovim's current working directory and `;R` runs live grep
  there. Both skip JS/TS `.test` and `.spec` files and everything under
  `__tests__/`, `test/`, and `tests/`.
- `;f` and `;r` include test files.

---

## Git workflow

- In Rex, use `Ctrl+Cmd+P` to open a GHQ project or worktree, `Ctrl+Cmd+G` for Lazygit, and `Ctrl+Cmd+R` for local Tuicr review. [Rex shortcuts and worktree actions](.config/rex/README.md)
- In Neovim, `:Orc projects` opens the Snacks GHQ picker to start a Rex session for a project.
- Use `<leader>gg` to open Snacks Lazygit at the active buffer’s Git checkout root or `<leader>gG` to start it in the buffer’s directory.
- `:TuicrReview` opens Tuicr for uncommitted changes. `:TuicrReview origin/main` reviews the commits from the merge base with `origin/main` through `HEAD`. Both open from the buffer’s directory and use the editor cwd for non-file buffers. [Tuicr CLI](https://github.com/agavra/tuicr/blob/main/docs/CLI.md)
- In Fish, `fzf_projects` previews projects across all GHQ roots and changes to the selected directory. When GHQ is unavailable, it searches `~/Developments`.

Use Worktrunk in Fish to manage your own worktrees. `wt list` shows the checkouts, `wt switch <branch>` switches to one, and `wt merge` or `wt remove` finishes a worktree. Use Orc for agent-owned task worktrees. [Worktrunk](https://worktrunk.dev/)

---

## **📜 How to Use**

1. [Takuya's blog - vim-setup-to-speed-up-javascript-coding-for-my-electron-and-react-native-apps](https://dev.to/craftzdog/my-vim-setup-to-speed-up-javascript-coding-for-my-electron-and-react-native-apps-4ebp)
2. [Takuya's blog - a-productive-command-line-git-workflow-for-indie-app-developers](https://dev.to/craftzdog/a-productive-command-line-git-workflow-for-indie-app-developers-k7d)
3. [GNU Stow cheat sheet](https://community.inkdrop.app/1670abd373a245635cce1efd87fb95d5/PHQECLN_)

---

## **📌 About Me**

- [LinkedIn](https://www.linkedin.com/in/cuong-cao-ngoc-792992229/)
- [GitHub](https://github.com/crafts69guy?tab=repositories)
- [Facebook](https://www.facebook.com/tony.cuong.39142/)
- 📧 Email: `crafts69.guy@gmail.com`

🚀 **Happy Coding!**
