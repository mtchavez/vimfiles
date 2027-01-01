# vimfiles

My Neovim config, built on [LazyVim](https://www.lazyvim.org). The legacy Vim setup lives at tag [v1.0.0](https://github.com/mtchavez/vimfiles/releases/tag/v1.0.0).

## Requirements

* macOS with [Homebrew](https://brew.sh), or Arch Linux with pacman (installs neovim, git, ripgrep, fd, fzf, lazygit).
* Any other OS, such as Debian or Ubuntu: put a current `nvim` on PATH (for example with `mise use -g neovim`), along with git, ripgrep, fd, fzf and lazygit, then pass `-n`. The distro neovim package is too old for LazyVim.
* `node` on PATH for Mason npm-based LSPs (provided by mise, not the Brewfile)
* A Nerd Font set in your terminal (for icons). Not installed by the Brewfile.
* A C compiler (Xcode CLT) for treesitter parsers
* Optional: `ANTHROPIC_API_KEY` in the environment for codecompanion

## Installation

    git clone https://github.com/mtchavez/vimfiles.git && cd vimfiles
    ./install.sh -u

* Runs `brew bundle`, or `pacman -S --needed` (via sudo) when brew is absent. With `-n` it installs no packages and needs `nvim` on PATH.
* Symlinks `~/.config/nvim` to `nvim/` in this repo. An existing config is moved to `~/.config/nvim.bak.<timestamp>`, never deleted.
* `-u` syncs plugins headlessly. Without it, LazyVim installs plugins on first launch.

Safe to re-run.

## Updating plugins

Run `:Lazy update` in nvim, then commit `nvim/lazy-lock.json`. Extras are tracked in `nvim/lazyvim.json`.
