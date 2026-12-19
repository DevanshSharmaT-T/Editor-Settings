# Terminal setup cheat sheet

Keys and commands for the tools in this setup: Kitty, tmux, zsh / Oh My Zsh, fzf, zoxide, lazygit, delta, difftastic, Git Town and Git LFS.

## Everyday workflows

Kitty hosts tmux, tmux holds one session per project, zsh runs inside each pane, and lazygit plus Git Town handle the git side.

**Start the day**

1. Open Kitty, run `tmux`: tmux-continuum restores last session's projects and panes.
2. `Ctrl+b s` lists sessions; pick the project.
3. In a pane, `cd <part of name>` (zoxide) or `Alt+Z` to hop to a folder that isn't in the layout.

**Start a feature**

1. `git hack my-feature` makes a branch off `main` (Git Town).
2. Edit in `nvim` (LazyVim) or Zed.
3. `lazygit`: stage with `space`, commit with `c`; press `|` on a diff to switch delta and difftastic.
4. `git sync` pulls `main` into the branch and pushes it.
5. `git propose` (or `G` on a branch in lazygit) opens the PR page.

**Find things fast**

- `Ctrl+R` searches shell history; `Ctrl+T` inserts a file path; `Tab` opens the fzf-tab menu.
- `Ctrl+Shift+E` in Kitty picks a URL off the screen and opens it.
- `git dft` shows uncommitted changes as a structural diff.

## Kitty

Kitty 0.32.2 with the Obsidian theme, remote control on `unix:/tmp/mykitty`. Kittens ship with Kitty; nothing to install.

| Keys / command | Does |
| --- | --- |
| `Ctrl+Shift+T` | New tab in the current folder (custom mapping) |
| `Ctrl+Shift+Enter` | New window (split) in the current folder (custom mapping) |
| `PgUp` / `PgDn` | Scroll the buffer (custom mapping) |
| `Ctrl+Shift+E` | Hints: pick a URL on screen, open it |
| `Ctrl+Shift+P` then `F` | Hints: pick a file path, paste it at the prompt |
| `Ctrl+Shift+U` | Unicode input: search and insert a character |
| `Ctrl+Shift+F2` / `Ctrl+Shift+F5` | Edit / reload `kitty.conf` |
| `kitten themes` | Browse themes live; writes `current-theme.conf` |
| `kitten diff a b` | Side-by-side diff of two files or folders |
| `kitten icat img.png` | Show an image in the terminal |

**With this setup:** `vim`/`nvim` call `nvi`, which swaps the font to Iosevka via `kitten @ load-config` and back on exit; that needs `allow_remote_control yes`, so keep it. Inside tmux, Kitty's own splits and tabs still work, but use one or the other per window to avoid nested layouts.

## tmux

tmux 3.4, prefix `Ctrl+b` (default), mouse on, vi keys in copy mode. Plugins via TPM: resurrect, continuum (auto-restore on), yank.

| Keys (after `Ctrl+b`) | Does |
| --- | --- |
| `%` / `"` | Split left-right / top-bottom |
| arrows | Move between panes (or click) |
| `z` | Zoom the pane full-screen, again to unzoom |
| `x` | Close pane |
| `c` / `n` / `p` / `,` | New / next / previous / rename window |
| `s` | Pick a session (per-project sessions) |
| `$` / `(` / `)` | Rename / previous / next session |
| `d` | Detach; `tmux a` re-attaches |
| `m` | Toggle mouse, so Kitty can select text (custom binding) |
| `[` or `PgUp` | Copy mode; `Space` select, `y` copy to clipboard (yank) |
| `Ctrl+s` / `Ctrl+r` | Save / restore all sessions now (resurrect) |
| `I` / `U` | Install / update plugins (TPM) |

**With this setup:** continuum saves every 15 min and restores when tmux starts, so per-project sessions survive reboots. New project session: `tmux new -s name -c ~/Desktop/__/name`. Use full paths in session layouts, since `cd name` jumps through zoxide.

## zsh and Oh My Zsh

Theme `dstufft` with a custom `precmd` prompt. Plugins load in this order: `git asdf fzf zoxide fzf-tab zsh-autosuggestions zsh-syntax-highlighting`.

| Keys / command | Does |
| --- | --- |
| `→` or `End` | Accept the grey autosuggestion (from history, then completion) |
| `Alt+F` | Accept the next word of the suggestion |
| `Ctrl+Backspace` / `Ctrl+Delete` | Delete word left / right (custom bindings) |
| green / red command | Syntax highlighting: command exists / doesn't |
| `gst` `ga` `gcmsg "msg"` `gp` `gl` `gco` `glog` | `git` plugin aliases: status, add, commit, push, pull, checkout, log graph |
| `alias \| grep git` | List every alias a plugin defines |
| `vim` / `nvim` | Run `nvi`: Neovim with the Iosevka font swap |
| `lazygit` | Wrapped: logs WakaTime heartbeats while open |
| `zed1` / `zed2`, `claude1` / `claude2` | Zed or Claude Code under account 1 or 2 |

**With this setup:** reload after editing with `exec zsh`. Keep `zsh-syntax-highlighting` last in `plugins` and `fzf-tab` before `zsh-autosuggestions`.

## fzf and fzf-tab

fzf 0.44 (apt) through the Oh My Zsh `fzf` plugin; fzf-tab replaces the normal Tab menu.

| Keys | Does |
| --- | --- |
| `Ctrl+R` | Fuzzy-search shell history; `Enter` puts it on the prompt |
| `Ctrl+T` | Pick files, insert their paths at the cursor |
| `Alt+C` | Pick a subfolder and `cd` into it |
| `Tab` | fzf-tab menu for any completion: files, git branches, flags, processes |
| type in the menu | Filter; `Enter` accepts |
| `/` in the menu | Accept the folder and keep completing inside it |
| `<` / `>` in the menu | Switch completion group, e.g. local vs remote branches |
| `Tab` / `Shift+Tab` in `Ctrl+T` | Mark several files in the `Ctrl+T` picker; in the Tab menu use `Ctrl+Space` |

**With this setup:** `git checkout <Tab>` or `git switch <Tab>` lists branches in fzf; `kill <Tab>` picks a process. Use `Alt+C` for folders below you, zoxide (`cd`, `Alt+Z`) for folders anywhere.

## zoxide

zoxide runs `cd` itself (`ZOXIDE_CMD_OVERRIDE=cd`); `z` and `zi` are kept as aliases. It ranks folders by how often and how recently you visit them.

| Command / keys | Does |
| --- | --- |
| `cd editor` | Jump to the best match: `~/Desktop/__/Editor-Settings` |
| `cd assoc front` | Several words narrow it: `associates-frontend` |
| `cd path`, `cd`, `cd -`, `cd ..` | Same as plain `cd` |
| `cdi` / `zi` / `Alt+Z` | Fuzzy-pick from every folder zoxide knows |
| `cd foo<Space><Tab>` | Pick among matches for `foo` |
| `zoxide add <dir>` / `zoxide remove <dir>` | Teach or forget a folder |
| `zoxide query -ls` | List known folders with scores |

**With this setup:** seeded with all projects in `~/Desktop/__`, `~/Desktop/Workspace`, `~/Desktop/Devansh` and the nvim, kitty and lazygit config folders. A new clone is known after one `cd` into it.

## lazygit

lazygit 0.68, edits open in Zed, auto-fetch on. Press `?` in any panel for its full key list.

| Keys | Where | Does |
| --- | --- | --- |
| `space` / `a` | Files | Stage file / stage all |
| `c` | Files | Commit |
| `x` | Files | Commit without pre-commit hooks (custom) |
| `E` | Files, commit files | Open in Zed (custom) |
| `M` | Files | Open `git mergetool` on a conflict (custom) |
| `P` / `p` | Anywhere | Push / pull |
| `\|` | Diff view | Switch delta ↔ difftastic |
| `Ctrl+T` | Files, commits | Open the change in `git difftool` (difftastic) |
| `X` | Anywhere | Git Town menu (custom): `s` sync, `S` sync all, `h` hack, `a` append, `p` propose, `b` branch tree, `c` continue, `u` undo |
| `G` | Local branches | Open the GitHub compare/PR page, no `gh` needed (custom) |
| `y` | Local branches | Delete local branches whose remote is gone (custom) |
| `U` | Commits | Undo last commit, keep changes staged (custom) |
| `z` / `Z` | Anywhere | Undo / redo the last lazygit action |

**With this setup:** launching via the `lazygit` wrapper logs WakaTime time against the repo. Git Town menu commands run in a terminal view; press Enter to return to lazygit.

## delta and difftastic

delta colors normal line diffs everywhere; difftastic (0.72) compares by syntax, so moved code and reformatting stop looking like rewrites.

| Command / keys | Uses | Does |
| --- | --- | --- |
| `git diff`, `git show`, `git log -p` | delta | Line numbers, syntax colors, clickable file links |
| `git add -p` | delta | Colored hunks while staging pieces |
| `n` / `N` in the pager | delta | Jump to next / previous file |
| `git dft` | difftastic | Uncommitted changes as a structural diff |
| `git dft HEAD~1` | difftastic | Changes since the previous commit |
| `git dft main -- file` | difftastic | One file against `main` |
| `difft a.ts b.ts` | difftastic | Compare two files directly |
| `\|` in lazygit | both | Switch the diff view between them |

**With this setup:** delta is set in `~/.gitconfig` (`core.pager`, `interactive.diffFilter`, line numbers, `base16-256` theme). difftastic is `diff.tool`, so `git difftool` and lazygit's `Ctrl+T` use it. Plain `git diff` stays on delta.

## Git Town

Git Town 24.3 automates the branch chores: branching off fresh `main`, syncing, pushing, proposing, and cleaning up merged branches. The first command in a repo asks you to confirm the main branch once.

| Command | lazygit `X` + | Does |
| --- | --- | --- |
| `git hack name` | `h` | Pull `main`, branch `name` off it |
| `git sync` | `s` | Pull parent into branch, push; deletes branches merged upstream |
| `git town sync --all` | `S` | Sync every local branch |
| `git propose` | `p` | Push and open the PR page |
| `git append name` | `a` | New branch stacked on the current one |
| `git prepend name` | | New branch inserted between current and its parent |
| `git town branch` | `b` | Show the branch tree |
| `git town continue` | `c` | Resume after you fix a conflict |
| `git town undo` | `u` | Undo the last Git Town command |
| `git compress` | | Squash the branch into one commit |
| `git park` | | Stop syncing a branch for now |
| `git set-parent` / `git diff-parent` | | Re-parent a branch / diff against its parent |

**With this setup:** these aliases are in `~/.gitconfig`, which isn't in this repo. A day's loop: `git hack x` → commit in lazygit → `git sync` → `git propose` → after merge, `git sync` removes the branch.

## Git LFS

Git LFS 3.4 (apt) keeps big binaries (videos, design files, wallpapers) out of git history and stores pointers instead. It's set up globally; it does nothing in a repo until you track a pattern.

| Command | Does |
| --- | --- |
| `git lfs track "*.psd"` | Store matching files in LFS; writes `.gitattributes` |
| `git add .gitattributes` | Commit the tracking rule with the repo |
| `git lfs ls-files` | List files stored in LFS |
| `git lfs pull` | Download LFS files after a clone or checkout |
| `git lfs migrate import --include="*.mp4"` | Move existing big files into LFS (rewrites history) |
| `git lfs status` | Show LFS files about to be committed |

**With this setup:** a fit for `wallpaper`, `web-wallpaper` and `design` if their assets grow. Editor-Settings has LFS hooks from setup; `git lfs uninstall --local` removes them there.
