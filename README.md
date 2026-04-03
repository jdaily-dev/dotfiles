# Dotfiles

Personal terminal configuration for WSL2 (Ubuntu).

## What's Included

| Directory | What |
|---|---|
| `zsh/` | Zsh config, Powerlevel10k theme, env vars |
| `tmux/` | Tmux config + custom scripts |
| `nvim/` | Neovim config (NvChad v2.5 based) |
| `lazygit/` | Lazygit custom commands (worktree + nvim integration) |
| `git/` | Git config + global ignore |
| `scripts/` | Custom shell scripts (tmux-windownizer) |

## Prerequisites

Everything below must be installed **before** running `install.sh`.

### Core Tools

| Tool | Used By | Install |
|---|---|---|
| [zsh](https://www.zsh.org/) | Shell | `sudo apt install zsh` then `chsh -s $(which zsh)` |
| [Oh My Zsh](https://ohmyz.sh/) | Zsh framework | `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"` |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | Zsh theme | `git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k` |
| [Neovim](https://neovim.io/) (0.10+) | Editor | `sudo apt install neovim` or build from source |
| [tmux](https://github.com/tmux/tmux) (3.4+) | Terminal multiplexer | `sudo apt install tmux` |
| [TPM](https://github.com/tmux-plugins/tpm) | Tmux plugin manager | `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm` |

### Zsh Plugins (into Oh My Zsh custom)

| Plugin | Install |
|---|---|
| zsh-autosuggestions | `git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions` |
| zsh-syntax-highlighting | `git clone https://github.com/zsh-users/zsh-syntax-highlighting ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting` |
| you-should-use | `git clone https://github.com/MichaelAqworter/zsh-you-should-use ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/you-should-use` |

### CLI Tools

| Tool | Used By | Install |
|---|---|---|
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finder (zshrc, tmux, lazygit) | `git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf && ~/.fzf/install` |
| [fd](https://github.com/sharkdogbo/fd) | File finder (fzf default command) | `sudo apt install fd-find` then `ln -s $(which fdfind) ~/.local/bin/fd` |
| [bat](https://github.com/sharkdogbo/bat) | Syntax-highlighted file preview (fzf) | `sudo apt install bat` then `ln -s $(which batcat) ~/.local/bin/bat` |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Code search (nvim telescope) | `sudo apt install ripgrep` |
| [lsd](https://github.com/lsd-rs/lsd) | Modern ls replacement (aliased in zshrc) | `sudo apt install lsd` |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git TUI | See [releases](https://github.com/jesseduffield/lazygit#installation) |
| [gh](https://cli.github.com/) | GitHub CLI | `sudo apt install gh` then `gh auth login` |

### Neovim Dependencies

| Tool | Used By | Install |
|---|---|---|
| [neovim-remote (nvr)](https://github.com/mhinz/neovim-remote) | Lazygit nvim integration | `python3 -m venv ~/.local/share/nvr-venv && ~/.local/share/nvr-venv/bin/pip install neovim-remote && ln -s ~/.local/share/nvr-venv/bin/nvr ~/.local/bin/nvr` |
| [.NET SDK](https://dotnet.microsoft.com/) | C# LSP (Roslyn), neotest | `sudo apt install dotnet-sdk-9.0` (or whichever version) |
| [StyLua](https://github.com/JohnnyMorganz/StyLua) | Lua formatting (conform.nvim) | `cargo install stylua` or grab a binary from releases |
| A [Nerd Font](https://www.nerdfonts.com/) | Icons in nvim, tmux, p10k | Install on your **Windows** terminal (e.g., MesloLGS NF) |

### Optional

| Tool | Used By | Install |
|---|---|---|
| [wslview](https://github.com/wslutilities/wslu) | Open URLs from WSL in Windows browser | `sudo apt install wslu` |
| [ascii-image-converter](https://github.com/TheZoraiz/ascii-image-converter) | Image to ASCII art | Binary in `~/.local/bin/` |

## Install

```bash
git clone https://github.com/<you>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh
```

After install:

1. **Tmux plugins**: Open tmux and press `prefix + I` (Ctrl-s then I) to install TPM plugins
2. **Neovim plugins**: Open nvim — Lazy.nvim will auto-install plugins on first launch
3. **Neovim LSPs**: Run `:Mason` in nvim to install language servers
4. **pgpass**: If using database connections, create `~/.pgpass` with `chmod 600`
