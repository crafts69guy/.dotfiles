# XDG base dir — make tools (lazygit, etc.) read configs from ~/.config on macOS
set -gx XDG_CONFIG_HOME $HOME/.config

# React Native: force New Architecture for CocoaPods and Xcode builds
set -gx RCT_NEW_ARCH_ENABLED 1
set -gx REACT_TERMINAL Ghostty

# User-installed CLIs must also be available to non-interactive runners such as Codex.
fish_add_path $HOME/.local/bin

# Android development
# Gradle 9 needs Java 17–21; macOS default is JDK 26 and Homebrew openjdk@17 is
# keg-only (not registered with /usr/libexec/java_home), so pin it explicitly.
set -gx JAVA_HOME /opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home
if test -d $HOME/Library/Android/sdk
    set -gx ANDROID_HOME $HOME/Library/Android/sdk
    fish_add_path $ANDROID_HOME/emulator $ANDROID_HOME/platform-tools
end

# Local secrets (not tracked by git)
test -f (dirname (status --current-filename))/config-local.fish
and source (dirname (status --current-filename))/config-local.fish

# pnpm's data and global packages
set -gx PNPM_HOME "$HOME/Library/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
if not contains -- "$PNPM_HOME/bin" $PATH
    set -gx PATH $PATH "$PNPM_HOME/bin"
end

if status is-interactive
    set -gx TERM tmux-256color

    # aliases
    alias ls "ls -p -G"
    alias la "ls -A"
    alias ll "ls -l"
    alias lla "ll -A"
    alias g git
    alias c claude
    alias oc opencode
    alias pp pnpm
    command -qv nvim && alias vim nvim

    set -gx EDITOR nvim

    # Never put a relative `bin` on PATH: any repo's ./bin would shadow real commands.
    # fish_add_path skips missing dirs and never duplicates in nested shells.
    fish_add_path ~/bin
    # Commands to run in interactive sessions can go here
    set -g fish_prompt_pwd_dir_length 1
    set -g theme_display_user yes
    set -g theme_hide_hostname no
    set -g theme_hostname always
    set -g theme_git_worktree_support yes
    set -g theme_display_docker_machine yes
    set -g theme_display_node yes
    set -g theme_powerline_fonts yes
    set -g theme_display_user ssh
    set -g theme_display_hostname ssh
end

# opencode
fish_add_path /Users/caongoccuong/.opencode/bin

# Added by Antigravity
fish_add_path /Users/caongoccuong/.antigravity/antigravity/bin

switch (uname)
    case Darwin
        source (dirname (status --current-filename))/config-osx.fish
    case Linux
        source (dirname (status --current-filename))/config-linux.fish
end

if command -q mise; and not functions -q mise
    if status is-interactive
        mise activate fish | source
    else
        mise activate --shims fish | source
    end
end
