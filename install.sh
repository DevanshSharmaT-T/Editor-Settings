#!/usr/bin/env bash
# Editor-Settings installer
#
#   1. If GitHub CLI (gh) is installed and logged in, offer to share your
#      current local setup back to the repo (fork -> branch -> PR).
#   2. Install the latest configs from `master` in one go.
#      Existing files are backed up as <file>.bak.<timestamp> first.
#
# Usage:
#   bash install.sh            # interactive
#   bash install.sh --yes      # skip install confirmation (sharing still asks)
#   bash install.sh --no-share # skip the sharing step

set -euo pipefail

REPO="DevanshSharmaT-T/Editor-Settings"
REPO_URL="https://github.com/${REPO}.git"
BRANCH="master"
STAMP="$(date +%Y%m%d-%H%M%S)"

ASSUME_YES=0
SKIP_SHARE=0
for arg in "$@"; do
  case "$arg" in
    -y|--yes) ASSUME_YES=1 ;;
    --no-share) SKIP_SHARE=1 ;;
    -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*"; }
ok()   { printf '\033[1;32m✓\033[0m %s\n' "$*"; }

ask() { # ask "question" -> 0 on yes
  local reply
  read -r -p "$1 [y/N] " reply </dev/tty || return 1
  [[ "$reply" =~ ^[Yy]$ ]]
}

command -v git >/dev/null || { echo "git is required." >&2; exit 1; }

# --- Destination paths -------------------------------------------------------
if [[ "$(uname -s)" == "Darwin" ]]; then
  VSCODE_DIR="$HOME/Library/Application Support/Code/User"
  SUBLIME_DIR="$HOME/Library/Application Support/Sublime Text/Packages/User"
  LAZYGIT_DIR="$HOME/Library/Application Support/lazygit"
else
  VSCODE_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User"
  SUBLIME_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/sublime-text/Packages/User"
  LAZYGIT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/lazygit"
fi
CFG="${XDG_CONFIG_HOME:-$HOME/.config}"

# "repo path|local path" (directories end without slash, handled by copy_item)
MAP=(
  "vscode/setting.json|$VSCODE_DIR/settings.json"
  "zed/setting.json|$CFG/zed/settings.json"
  "subllimetext/setting.json|$SUBLIME_DIR/Preferences.sublime-settings"
  "Niri/config.kdl|$CFG/niri/config.kdl"
  "lazygit/config.yml|$LAZYGIT_DIR/config.yml"
  "lazyvim |$CFG/nvim"
  "terminal/oh_my_zsh/.zshrc|$HOME/.zshrc"
  "terminal/tmux/.tmux.conf|$HOME/.tmux.conf"
  "terminal/kitty/kitty.conf|$CFG/kitty/kitty.conf"
  "terminal/kitty/current-font.conf|$CFG/kitty/current-font.conf"
)

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# --- 1. Share your setup -----------------------------------------------------
share_setup() {
  if ! command -v gh >/dev/null; then
    info "GitHub CLI (gh) not found, skipping sharing step."
    return
  fi
  if ! gh auth status >/dev/null 2>&1; then
    warn "gh is installed but not logged in (run 'gh auth login'). Skipping sharing step."
    return
  fi
  ask "Would you like to share your current setup with ${REPO} (opens a PR)?" || return 0

  local user
  user="$(gh api user --jq .login)"
  info "Forking ${REPO} as ${user}..."
  gh repo fork "$REPO" --clone=false >/dev/null 2>&1 || true

  local dir="$WORK/share"
  gh repo clone "${user}/Editor-Settings" "$dir" -- --quiet
  git -C "$dir" remote add upstream "$REPO_URL" 2>/dev/null || true
  git -C "$dir" fetch --quiet upstream "$BRANCH"
  git -C "$dir" checkout --quiet -B "$user" "upstream/$BRANCH"

  # Contributor configs go in <editor folder>/<username>/ (see GUIDE.md)
  local entry src dst target found=0
  for entry in "${MAP[@]}"; do
    src="${entry%%|*}"; dst="${entry#*|}"
    [[ -e "$dst" ]] || continue
    if [[ -d "$dst" ]]; then
      target="$dir/${src}/${user}"
      mkdir -p "$target"
      rsync -a --exclude '.git' "$dst/" "$target/" 2>/dev/null || cp -R "$dst/." "$target/"
    else
      target="$dir/$(dirname "$src")/${user}/$(basename "$src")"
      mkdir -p "$(dirname "$target")"
      cp "$dst" "$target"
    fi
    found=1
    ok "Collected $dst"
  done

  if [[ $found -eq 0 ]]; then
    warn "No local configs found to share."
    return
  fi

  warn "Review before pushing: config files can contain tokens, paths or other private data."
  git -C "$dir" status --short
  ask "Push these files to your fork and open a PR?" || return 0

  git -C "$dir" add -A
  git -C "$dir" commit --quiet -m "Add ${user}'s setup"
  git -C "$dir" push --quiet -u origin "$user" --force-with-lease
  if gh pr create --repo "$REPO" --base "$BRANCH" --head "${user}:${user}" \
    --title "Add ${user}'s setup" \
    --body "Configs shared via install.sh by @${user}."; then
    ok "Pull request opened."
  else
    warn "Could not open PR (one may already exist)."
  fi
}

[[ $SKIP_SHARE -eq 1 ]] || share_setup

# --- 2. Install latest master ------------------------------------------------
info "Fetching latest ${BRANCH} from ${REPO}..."
git clone --quiet --depth 1 --branch "$BRANCH" "$REPO_URL" "$WORK/src"

if [[ $ASSUME_YES -eq 0 ]]; then
  echo "This will install configs for: VS Code, Zed, Sublime Text, Niri, lazygit, LazyVim, zsh, tmux, kitty."
  echo "Existing files are backed up as *.bak.${STAMP}."
  ask "Continue?" || { info "Aborted."; exit 0; }
fi

backup() {
  [[ -e "$1" || -L "$1" ]] || return 0
  mv "$1" "$1.bak.${STAMP}"
  info "Backed up $1 -> $1.bak.${STAMP}"
}

for entry in "${MAP[@]}"; do
  src="$WORK/src/${entry%%|*}"; dst="${entry#*|}"
  if [[ ! -e "$src" ]]; then
    warn "Missing in repo, skipped: ${entry%%|*}"
    continue
  fi
  mkdir -p "$(dirname "$dst")"
  backup "$dst"
  if [[ -d "$src" ]]; then
    cp -R "$src" "$dst"
  else
    cp "$src" "$dst"
  fi
  ok "Installed $dst"
done

ok "Done. Restart your editors/terminal to pick up the new configs."
