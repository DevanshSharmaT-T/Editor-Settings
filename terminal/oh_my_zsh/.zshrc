# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Enables Kitty to track your current directory for new tabs
# [[ "$TERM" == "xterm-kitty" ]] && alias kitty="kitty +kitten shell_integration"

# SET THE THEME
ZSH_THEME="dstufft"

# 1. Added zsh-syntax-highlighting to the plugins list
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
# zoxide takes over cd: "cd editor" jumps to the best match, plain "cd path" still works
ZOXIDE_CMD_OVERRIDE=cd
# fzf-tab must load before zsh-autosuggestions; zsh-syntax-highlighting stays last
plugins=(git asdf fzf zoxide fzf-tab zsh-autosuggestions zsh-syntax-highlighting)

# Load Oh My Zsh framework
source $ZSH/oh-my-zsh.sh

# Keep z and zi alongside cd and cdi; Alt+Z opens the zi fuzzy picker from the prompt
alias z='cd' zi='cdi'
_zoxide_zi_widget() { __zoxide_zi </dev/tty; zle reset-prompt; }
zle -N _zoxide_zi_widget
bindkey '^[z' _zoxide_zi_widget

# Git Town completion, so "git town <TAB>" and "git-town <TAB>" complete subcommands
command -v git-town &>/dev/null && source <(git-town completions zsh)

# Ctrl+Backspace / Ctrl+Delete delete whole words (pairs with Ctrl+Arrow word jumps)
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word

# --- User Customizations ---

export PATH="$HOME/.local/bin:$PATH"
#export PATH="$PATH:$(go env GOPATH)/bin"
export PATH="$(go env GOPATH)/bin:$PATH"
export PAGER="vimpager"
# export MANPAGER="vimpager"
export TERM=xterm-256color
export EDITOR="zed --wait"
export VISUAL="zed --wait"
export GIT_EDITOR="zed --wait"

# NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ASDF Setup (Removed the invalid completion line that caused errors)
# . "$HOME/.asdf/asdf.sh"
# ASDF (0.16+)
export ASDF_DATA_DIR="$HOME/.asdf"
export PATH="$ASDF_DATA_DIR/shims:$PATH"

# Hyprland Autostart
if [[ -z $DISPLAY ]] && [[ $(tty) = /dev/tty3 ]]; then
    export WLR_NO_HARDWARE_CURSORS=1
    exec dbus-run-session Hyprland
fi

typeset -U PATH
setopt PROMPT_SUBST

# --- FINAL ABSOLUTE PROMPT OVERRIDE ---

function get_git_status_clean() {
  git rev-parse --is-inside-work-tree &>/dev/null || return 0
  local branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
  local dirty=""
  if [[ -n $(git status -s 2>/dev/null) ]]; then
    dirty="%f⚠️"
  fi
  echo " %F{magenta}($branch)%f$dirty"
}

function precmd() {
  PROMPT='%F{green}%c%f$(get_git_status_clean) => '
}

[[ -s "/home/dioe/.gvm/scripts/gvm" ]] && source "/home/dioe/.gvm/scripts/gvm"

# bun completions
[ -s "/home/dioe/.bun/_bun" ] && source "/home/dioe/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Custom Neovim launcher with font swapping
nvi() {
    kitten @ load-config -o "font_family=Iosevka Nerd Font" -o "modify_font cell_height 105%"
    command nvim "$@"
    kitten @ load-config -o "font_family=FantasqueSansM Nerd Font Mono Bold" -o "modify_font cell_height 100%"
}

alias vim='nvi'
alias nvim='nvi'
alias claude1='HOME="$HOME/.claude-account-1" claude'
alias claude2='HOME="$HOME/.claude-account-2" claude'
# Each Zed account runs with its own HOME, so links fell back to Firefox, or opened
# Zen in a fresh profile. ~/.config/zed-accounts/mimeapps.list points links at
# zen-main-profile.desktop, which starts Zen with the real HOME (normal profile).
_zed_account() {
  local real_home="$HOME" account="$1"; shift
  XDG_CONFIG_DIRS="$real_home/.config/zed-accounts:${XDG_CONFIG_DIRS:-/etc/xdg}" \
    XDG_DATA_DIRS="$real_home/.local/share:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}" \
    HOME="$real_home/.claude-account-$account" zed "$@"
}
zed1() { _zed_account 1 "$@"; }
zed2() { _zed_account 2 "$@"; }

# Lazygit has no official WakaTime plugin, so this sends a heartbeat on launch,
# then checks the repo once a minute while it's open and sends one only when
# something actually changed: a commit, checkout, staging, branch, stash, push
# or pull. An idle lazygit window logs nothing. Tagged to the repo it's in.
_lazygit_state() {
  git -C "$1" rev-parse HEAD 2>/dev/null
  git -C "$1" ls-files --stage 2>/dev/null
  git -C "$1" for-each-ref --format='%(objectname) %(refname)' 2>/dev/null
}

lazygit() {
  local root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
  local hb_args=(--entity lazygit --entity-type app --project "$(basename "$root")" --category "code reviewing" --plugin "lazygit-wakatime/0.2.0")

  wakatime-cli "${hb_args[@]}" &>/dev/null
  (
    local last="$(_lazygit_state "$root" | md5sum)" now
    while sleep 60; do
      now="$(_lazygit_state "$root" | md5sum)"
      if [[ "$now" != "$last" ]]; then
        wakatime-cli "${hb_args[@]}" &>/dev/null
        last="$now"
      fi
    done
  ) &!
  local hb_pid=$!

  command lazygit "$@"

  kill "$hb_pid" &>/dev/null
}
eval "$(~/.local/bin/mise activate zsh)"
export PATH="$HOME/.npm-global/bin:$PATH"

[ -f "$HOME/.local/share/skill-manager/completion.zsh" ] && . "$HOME/.local/share/skill-manager/completion.zsh" # added by athenaeum-cli
