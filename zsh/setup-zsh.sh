
#!/usr/bin/env bash
set -Eeuo pipefail

echo "🚀 Setting up your Ubuntu developer terminal..."

# 1. Install system packages
sudo apt update
sudo apt install -y \
  zsh git curl fzf ripgrep fd-find \
  bat btop tree jq zoxide eza

# 2. Install zsh-autosuggestions
mkdir -p "$HOME/.zsh"

if [[ ! -d "$HOME/.zsh/zsh-autosuggestions/.git" ]]; then
  git clone https://github.com/zsh-users/zsh-autosuggestions \
    "$HOME/.zsh/zsh-autosuggestions"
else
  git -C "$HOME/.zsh/zsh-autosuggestions" pull --ff-only
fi

# 3. Install zsh-syntax-highlighting
if [[ ! -d "$HOME/.zsh/zsh-syntax-highlighting/.git" ]]; then
  git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
    "$HOME/.zsh/zsh-syntax-highlighting"
else
  git -C "$HOME/.zsh/zsh-syntax-highlighting" pull --ff-only
fi

# 4. Install Atuin
if ! command -v atuin >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -LsSf \
    https://setup.atuin.sh | sh
fi

# 5. Install Starship
if ! command -v starship >/dev/null 2>&1; then
  curl -sS https://starship.rs/install.sh | sudo sh -s -- -y
fi

# 6. Configure Zsh
cp "$HOME/.zshrc" "$HOME/.zshrc.backup.$(date +%Y%m%d%H%M%S)" 2>/dev/null || true

cat > "$HOME/.zshrc" <<'ZSHRC'
# =====================================
# ZSH DEVELOPER CONFIGURATION
# =====================================

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE

# Key bindings
bindkey -e

# PATH
export PATH="$HOME/.atuin/bin:$HOME/.local/bin:$PATH"

# Zoxide
eval "$(zoxide init zsh)"

# Atuin
if (( $+commands[atuin] )); then
  eval "$(atuin init zsh)"
fi

# Autosuggestions
source "$HOME/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh"
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# FZF
if [[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ]]; then
  source /usr/share/doc/fzf/examples/key-bindings.zsh
fi

# Directory navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# Eza aliases
if (( $+commands[eza] )); then
  alias ls='eza --icons'
  alias ll='eza -lah --icons --git'
  alias la='eza -a --icons'
  alias lt='eza --tree --level=2 --icons'
fi

# Bat
if (( $+commands[batcat] )); then
  alias cat='batcat'
elif (( $+commands[bat] )); then
  alias cat='bat'
fi

# Git shortcuts
alias gs='git status'
alias ga='git add'
alias gc='git commit'
alias gp='git push'
alias gl='git log --oneline --graph --decorate'

# Utilities
alias cls='clear'
alias df='df -h'
alias ports='ss -tulnp'

# Starship
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi

# Syntax highlighting MUST load last
source "$HOME/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
ZSHRC

# 7. Starship configuration
mkdir -p "$HOME/.config"

if [[ ! -f "$HOME/.config/starship.toml" ]]; then
  cat > "$HOME/.config/starship.toml" <<'TOML'
add_newline = true

[directory]
truncation_length = 0
truncate_to_repo = false
style = "bold cyan"
format = "[$path]($style) "

[nodejs]
disabled = true

[git_branch]
symbol = " "
style = "bold purple"

[git_status]
style = "bold yellow"
TOML
fi

# 8. Set Zsh as default shell
ZSH_PATH="$(command -v zsh)"
if [[ "$SHELL" != "$ZSH_PATH" ]]; then
  chsh -s "$ZSH_PATH"
fi

echo ""
echo "✅ Zsh developer environment configured!"
echo ""
echo "Installed/configured:"
echo "  - Zsh"
echo "  - Autosuggestions"
echo "  - Syntax highlighting"
echo "  - Atuin"
echo "  - Zoxide"
echo "  - Eza"
echo "  - FZF"
echo "  - Ripgrep"
echo "  - Bat"
echo "  - Btop"
echo "  - Starship"
echo ""
echo "Restart your terminal or run: exec zsh"
