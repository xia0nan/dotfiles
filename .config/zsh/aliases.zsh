# ------------------------------------------------------------
# General shell aliases
# ------------------------------------------------------------

# Reload zsh config after editing aliases/functions.
alias reload='source ~/.zshrc'

# Clear terminal screen.
alias c='clear'

# Clear terminal scrollback and screen.
alias cls='clear && printf "\e[3J"'

# Show each PATH entry on a separate line.
alias path='echo $PATH | tr ":" "\n"'

# Show current directory.
alias pwdp='pwd'

# Open current directory in Finder.
alias finder='open .'

# Open current directory in VS Code.
alias codehere='code .'

# Edit main zsh entrypoint.
alias zshrc='code ~/.zshrc'

# Edit aliases file.
alias aliases='code ~/.config/zsh/aliases.zsh'

# Edit functions file.
alias funcs='code ~/.config/zsh/functions.zsh'

# Edit tool initialization file.
alias toolszsh='code ~/.config/zsh/tools.zsh'


# ------------------------------------------------------------
# Navigation aliases
# ------------------------------------------------------------

# Go up one directory.
alias ..='cd ..'

# Go up two directories.
alias ...='cd ../..'

# Go up three directories.
alias ....='cd ../../..'

# Go up four directories.
alias .....='cd ../../../..'

# Go to home directory.
alias home='cd ~'

# Go to Desktop.
alias desktop='cd ~/Desktop'

# Go to Downloads.
alias downloads='cd ~/Downloads'

# Go to Documents.
alias documents='cd ~/Documents'

# Go to common projects folder.
# Change this path if your projects live somewhere else.
alias projects='cd ~/Projects'

# Do NOT alias cd to z by default.
# zoxide already gives you:
#   z <folder>
#   zi
# Keeping cd unchanged avoids surprises in scripts and AI-agent workflows.


# ------------------------------------------------------------
# eza: better ls
# ------------------------------------------------------------

# Basic listing with icons and directories first.
alias ls='eza --icons=auto --group-directories-first'

# Long listing, human-readable file sizes.
alias l='eza -lh --icons=auto --group-directories-first'

# Long listing including hidden files and Git status.
alias ll='eza -lah --git --icons=auto --group-directories-first'

# List all files including hidden files.
alias la='eza -la --git --icons=auto --group-directories-first'

# Compact listing.
alias l1='eza -1 --icons=auto --group-directories-first'

# Tree view two levels deep.
alias lt='eza --tree --level=2 --icons=auto --group-directories-first'

# Tree view three levels deep.
alias lt3='eza --tree --level=3 --icons=auto --group-directories-first'

# Tree view including hidden files, two levels deep.
alias lta='eza --tree --level=2 -a --icons=auto --group-directories-first'


# ------------------------------------------------------------
# bat: better cat
# ------------------------------------------------------------

# Use bat as a better cat without paging.
# Keeps normal cat unchanged for scripts, snippets, and agent workflows.
alias bcat='bat --paging=never'

# Full bat with paging.
alias catt='bat'

# Preview a file with line numbers and colors.
alias preview='bat --style=numbers --color=always'


# ------------------------------------------------------------
# ripgrep and fd
# ------------------------------------------------------------

# Short alias for ripgrep.
alias r='rg'

# Search text recursively, including hidden files, excluding .git.
alias rr='rg -n --hidden --glob "!.git"'

# Short alias for fd.
alias f='fd'

# Find files including hidden files, excluding .git.
alias ff='fd --hidden --exclude .git'

# Find directories including hidden directories, excluding .git.
alias ffd='fd --type d --hidden --exclude .git'

# Find only files.
alias fff='fd --type f --hidden --exclude .git'


# ------------------------------------------------------------
# jq: JSON tools
# ------------------------------------------------------------

# Short alias for jq.
alias j='jq'

# Pretty-print JSON.
alias jp='jq .'

# Pretty-print package.json.
alias pkg='jq . package.json'


# ------------------------------------------------------------
# tree
# ------------------------------------------------------------

# Show tree two levels deep.
alias tree2='tree -L 2'

# Show tree three levels deep.
alias tree3='tree -L 3'

# Show tree using eza instead of tree.
alias etree='eza --tree --icons=auto --group-directories-first'


# ------------------------------------------------------------
# Git aliases
# ------------------------------------------------------------

# Short alias for git.
alias g='git'

# Short status with branch info.
alias gs='git status -sb'

# Full git status.
alias gst='git status'

# Add one or more files.
alias ga='git add'

# Add all changed files.
alias gaa='git add .'

# Commit using editor.
alias gc='git commit'

# Commit with message.
# Usage:
#   gcm "message"
alias gcm='git commit -m'

# Amend previous commit without changing message.
alias gca='git commit --amend --no-edit'

# Push current branch.
alias gp='git push'

# Pull latest changes.
alias gpl='git pull'

# Fetch all remotes and prune deleted remote branches.
alias gf='git fetch --all --prune'

# Show recent commit graph.
alias gl='git log --oneline --graph --decorate --all -20'

# Show longer commit graph.
alias gla='git log --oneline --graph --decorate --all -50'

# Show unstaged diff.
alias gd='git diff'

# Show staged diff.
alias gds='git diff --staged'

# Show current branch name.
alias gbn='git branch --show-current'

# List branches.
alias gb='git branch'

# List all local and remote branches.
alias gba='git branch -a'

# Create and switch to new branch.
# Usage:
#   gco-new feature/my-branch
alias gco-new='git checkout -b'

# Switch branch.
alias gco='git checkout'

# Switch branch using newer git command.
alias gsw='git switch'

# Create and switch branch using newer git command.
alias gswc='git switch -c'

# Restore unstaged changes in a file.
alias gr='git restore'

# Restore staged file back to unstaged.
alias grs='git restore --staged'

# Stash changes.
alias gsta='git stash push -m'

# List stashes.
alias gstl='git stash list'

# Apply latest stash.
alias gstp='git stash pop'

# ------------------------------------------------------------
# GitHub CLI aliases
# ------------------------------------------------------------

# Open current GitHub repo in browser.
alias repo='gh repo view --web'

# Show pull request status.
alias prs='gh pr status'

# Open current pull request in browser.
alias pr='gh pr view --web'

# List pull requests.
alias prl='gh pr list'

# Create pull request interactively.
alias prc='gh pr create --web'

# Checkout pull request.
# Usage:
#   prco 123
alias prco='gh pr checkout'

# View GitHub issues.
alias issues='gh issue list'

# Create GitHub issue in browser.
alias issuec='gh issue create --web'


# ------------------------------------------------------------
# Python / uv aliases
# ------------------------------------------------------------

# Run Python through uv-managed project environments.
alias py='uv run python'

# Use uv's pip-compatible interface.
alias pip='uv pip'

# Create a local virtual environment using uv.
alias uvv='uv venv'

# Activate local virtual environment.
alias activate='source .venv/bin/activate'

# Run command inside uv environment.
alias uvr='uv run'

# Install Python packages into current uv environment.
alias uvi='uv pip install'

# List installed Python packages in current uv environment.
alias uvl='uv pip list'

# Run pytest through uv.
alias uvt='uv run pytest'


# ------------------------------------------------------------
# Node / npm aliases
# ------------------------------------------------------------

# npm install.
alias ni='npm install'

# npm run.
alias nr='npm run'

# npm run dev.
alias nd='npm run dev'

# npm run build.
alias nb='npm run build'

# npm test.
alias nt='npm test'

# Remove node_modules and package-lock, then reinstall.
# Use carefully.
alias nuke-node='rm -rf node_modules package-lock.json && npm install'


# ------------------------------------------------------------
# AI-agent / project workflow aliases
# ------------------------------------------------------------

# Start Codex CLI.
alias cx='codex'

# Open current repo in VS Code and start Codex in terminal manually.
alias work='code .'

# Show project structure two levels deep.
alias structure='eza --tree --level=2 --icons=auto --group-directories-first --git-ignore'

# Show project structure three levels deep.
alias structure3='eza --tree --level=3 --icons=auto --group-directories-first --git-ignore'

# Show important project files quickly.
alias project-files='fd "README|package.json|pyproject.toml|requirements.txt|Dockerfile|docker-compose|Makefile|.env.example" --hidden --exclude .git'


# ------------------------------------------------------------
# macOS convenience aliases
# ------------------------------------------------------------

# Show listening ports.
alias ports='lsof -iTCP -sTCP:LISTEN -n -P'

# Flush DNS cache on macOS.
alias flushdns='sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder'

# Show hidden files in Finder.
alias showhidden='defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder'

# Hide hidden files in Finder.
alias hidehidden='defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder'

# Copy current directory path to clipboard.
alias copypwd='pwd | pbcopy'

# Copy last command output manually by piping to pbcopy.
# Example:
#   ls | copy
alias copy='pbcopy'

# Open clipboard content as text in terminal.
alias paste='pbpaste'


# ------------------------------------------------------------
# Safety aliases
# ------------------------------------------------------------

# Ask before overwriting files with cp.
alias cp='cp -i'

# Ask before overwriting files with mv.
alias mv='mv -i'

# Ask before deleting files with rm.
# This is safer for interactive use.
alias rm='rm -i'

# Permanent remove without prompt.
# Use this only when you really mean it.
alias rmf='rm -rf'
