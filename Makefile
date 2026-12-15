SHELL := /bin/bash

.PHONY: lint fmt fmt-check

fish_files := '*.fish'
bash_files := '*.sh' .scripts/ide
zsh_files := .zprofile .zshenv .zshrc
neovim_lua := '.config/nvim/*.lua'
rex_lua := '.config/rex/*.lua'

fish_format_files := $(fish_files) \
	':(exclude,glob).config/fish/**/fisher.fish' \
	':(exclude,glob).config/fish/**/tide.fish' \
	':(exclude,glob).config/fish/**/_tide_*.fish' \
	':(exclude).config/fish/functions/tide' \
	':(exclude).config/fish/functions/fish_prompt.fish' \
	':(exclude).config/fish/functions/fish_mode_prompt.fish' \
	':(exclude,glob).config/fish/functions/__z*.fish' \
	':(exclude).config/fish/conf.d/z.fish' \
	':(exclude).config/fish/completions/bun.fish' \
	':(exclude).config/fish/completions/docker.fish' \
	':(exclude).config/fish/completions/ink2miao.fish' \
	':(exclude).config/fish/completions/orc.fish' \
	':(exclude).config/fish/completions/wt.fish'

tracked = set -o pipefail; git ls-files -z -- $(1) | xargs -0 -r $(2)

lint:
	$(call tracked,$(fish_files),-n 1 fish --no-config -n)
	$(call tracked,$(bash_files),shellcheck)
	$(call tracked,$(zsh_files),-n 1 zsh -f -n)
	$(call tracked,'*.lua',-n 1 luac -p)
	actionlint
	git diff --check
	git diff --cached --check

fmt:
	$(call tracked,$(fish_format_files),fish_indent --write)
	$(call tracked,$(bash_files),shfmt -i 2 -ci -w)
	$(call tracked,$(neovim_lua),stylua --config-path .config/nvim/stylua.toml --verify)
	$(call tracked,$(rex_lua),stylua --config-path .config/rex/stylua.toml --verify)

fmt-check:
	$(call tracked,$(fish_format_files),fish_indent --check)
	$(call tracked,$(bash_files),shfmt -i 2 -ci -d)
	$(call tracked,$(neovim_lua),stylua --config-path .config/nvim/stylua.toml --check)
	$(call tracked,$(rex_lua),stylua --config-path .config/rex/stylua.toml --check)
