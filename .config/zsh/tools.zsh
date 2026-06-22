# ~/.config/zsh/tools.zsh

# Homebrew
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Keep duplicate PATH entries out after login-shell startup files run.
typeset -gU path PATH

# User tool binaries, including uv-installed tools.
export PATH="$HOME/.local/bin:$PATH"

# direnv
if command -v direnv >/dev/null 2>&1; then
  eval "$(direnv hook zsh)"
fi

# Better default pager behavior for Git and command output.
export LESS='-FRX'
