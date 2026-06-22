# Dotfiles

Personal macOS development setup for zsh, Ghostty, Homebrew, and uv-first Python.

## Layout

Files are stored home-relative:

- `.zshrc`
- `.zprofile`
- `.config/zsh/tools.zsh`
- `.config/zsh/ui.zsh`
- `.config/zsh/aliases.zsh`
- `.config/zsh/functions.zsh`
- `.config/ghostty/config`
- `Brewfile`

## Restore

Install Homebrew packages:

```zsh
brew bundle --file ~/Developer/coding/dotfiles/Brewfile
```

Copy or symlink the tracked files into `$HOME`, then restart zsh:

```zsh
exec zsh
```

## Python

Python is uv-first:

- `uv` manages project environments and Python versions.
- `uv tool` replaces `pipx` for Python CLI tools.
- `pyenv` is intentionally not initialized.
- `~/.local/bin` remains on `PATH` for uv-installed tools and uv-managed Python shims.

Common commands:

```zsh
uv init my-project
uv python pin 3.12
uv add requests pytest
uv run python
uv run pytest
uv tool install ruff
```
