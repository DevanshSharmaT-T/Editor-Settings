<div align="center">

# Editor Settings

**Curated, ready-to-use configs for editors, terminals and window managers, installable with one command.**

[![CI](https://github.com/DevanshSharmaT-T/Editor-Settings/actions/workflows/ci.yml/badge.svg)](https://github.com/DevanshSharmaT-T/Editor-Settings/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/github/license/DevanshSharmaT-T/Editor-Settings)](./LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/DevanshSharmaT-T/Editor-Settings/master)](https://github.com/DevanshSharmaT-T/Editor-Settings/commits/master)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](./CONTRIBUTING.md)
![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20macOS-lightgrey)

[Quick install](#-quick-install) · [What's included](#-whats-included) · [Share your setup](#-share-your-setup) · [Contributing](#-contributing)

</div>

---

## ✨ Highlights

- **One-command setup.** `install.sh` pulls the latest `master` and installs every config to the right place on Linux or macOS.
- **Safe by default.** Existing files are backed up as `<file>.bak.<timestamp>` before anything is replaced.
- **Built-in sharing.** With the GitHub CLI, the installer can fork the repo, collect your own configs and open a pull request for you.
- **Community-driven.** Contributors keep their setups side by side in `<tool>/<username>/` folders, with issue forms, a PR template and CI checks.

## 🚀 Quick install

```bash
git clone https://github.com/DevanshSharmaT-T/Editor-Settings.git
cd Editor-Settings
bash install.sh
```

The installer runs in two steps:

1. **Share your setup (optional).** If [`gh`](https://cli.github.com/) is installed and logged in, it asks whether you want to contribute your current configs. See [Share your setup](#-share-your-setup).
2. **Install the latest configs.** It clones the latest `master`, asks for confirmation, backs up your existing files and copies each config into place.

| Flag | Effect |
|---|---|
| `--yes`, `-y` | Skip the install confirmation. The sharing step still asks. |
| `--no-share` | Skip the sharing step. |
| `--help`, `-h` | Show usage. |

To roll back, rename a `.bak.<timestamp>` file back to its original name.

> [!TIP]
> Want only one config? Browse its folder and copy the file manually. Each tool's destination is listed below.

## 📦 What's included

| Tool | Category | Repo path | Installed to (Linux) |
|---|---|---|---|
| [VS Code](https://code.visualstudio.com/) | Editor | [`vscode/`](./vscode) | `~/.config/Code/User/settings.json` |
| [Zed](https://zed.dev/) | Editor | [`zed/`](./zed) | `~/.config/zed/settings.json` |
| [Sublime Text](https://www.sublimetext.com/) | Editor | [`subllimetext/`](./subllimetext) | `~/.config/sublime-text/Packages/User/Preferences.sublime-settings` |
| [LazyVim](https://www.lazyvim.org/) | Editor | [`lazyvim /`](./lazyvim%20) | `~/.config/nvim/` |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git TUI | [`lazygit/`](./lazygit) | `~/.config/lazygit/config.yml` |
| [Kitty](https://sw.kovidgoyal.net/kitty/) | Terminal | [`terminal/kitty/`](./terminal/kitty) | `~/.config/kitty/` |
| [tmux](https://github.com/tmux/tmux) | Multiplexer | [`terminal/tmux/`](./terminal/tmux) | `~/.tmux.conf` |
| [oh-my-zsh](https://ohmyz.sh/) | Shell | [`terminal/oh_my_zsh/`](./terminal/oh_my_zsh) | `~/.zshrc` |
| [Niri](https://github.com/YaLTeR/niri) | Window manager | [`Niri/`](./Niri) | `~/.config/niri/config.kdl` |

On macOS, VS Code, Sublime Text and lazygit configs go under `~/Library/Application Support/` instead.

Some tools have extra notes in their own README, for example [Kitty themes](./terminal/kitty/README.md) and [tmux plugins](./terminal/tmux/README.md).

## 🗂️ Repository structure

```text
Editor-Settings/
├── install.sh            # One-command installer and setup sharing
├── vscode/               # VS Code settings
├── zed/                  # Zed settings
├── subllimetext/         # Sublime Text preferences
├── lazyvim /             # LazyVim (Neovim) config
├── lazygit/              # lazygit config
├── Niri/                 # Niri window manager config
├── terminal/
│   ├── kitty/            # Kitty terminal
│   ├── tmux/             # tmux + TPM plugins
│   └── oh_my_zsh/        # zsh / oh-my-zsh
└── .github/              # Issue forms, PR template, CI
```

## 🤝 Share your setup

Have a setup you like? Share it in under a minute:

```bash
gh auth login      # once
bash install.sh    # answer "y" when asked to share
```

The installer forks the repo, copies your local configs into `<tool>/<your-username>/` on a branch named after you, lists the files for review and opens a pull request only after you confirm.

> [!WARNING]
> Config files can contain tokens, private paths or other personal data. Always review the file list before confirming the push.

Prefer doing it by hand? Follow the step-by-step [GUIDE.md](./GUIDE.md).

## 🛠️ Contributing

Contributions of all sizes are welcome: new setups, fixes, docs and ideas.

- 📖 [Contributing guidelines](./CONTRIBUTING.md)
- 🧭 [Step-by-step guide](./GUIDE.md)
- 🐛 [Report a bug or request a config](https://github.com/DevanshSharmaT-T/Editor-Settings/issues/new/choose)
- 💬 [Discussions](https://github.com/DevanshSharmaT-T/Editor-Settings/discussions)
- 🤝 [Code of Conduct](./CODE_OF_CONDUCT.md)
- 🔒 [Security policy](./SECURITY.md)

## 📬 Contact

- [GitHub](https://github.com/DevanshSharmaT-T)
- [GitLab](https://gitlab.com/DevanshSharmaT_T)
- [LinkedIn](https://www.linkedin.com/in/devansh-sharma-a30329202)

## 📄 License

Released under the [MIT License](./LICENSE).
