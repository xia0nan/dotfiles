# ------------------------------------------------------------
# Custom shell functions
# ------------------------------------------------------------

# Create a directory and immediately cd into it.
# Usage:
#   mkcd my-new-folder
mkcd() {
  mkdir -p "$1" && cd "$1"
}

# Fuzzy cd into a directory using fd + fzf.
# Usage:
#   cdf
cdf() {
  local dir
  dir=$(fd --type d --hidden --exclude .git | fzf) && cd "$dir"
}

# Fuzzy open file in VS Code.
# Usage:
#   vf
vf() {
  local file
  file=$(fd --type f --hidden --exclude .git | fzf) && code "$file"
}

# Fuzzy preview file with bat.
# Usage:
#   bf
bf() {
  local file
  file=$(fd --type f --hidden --exclude .git | fzf --preview 'bat --style=numbers --color=always {}') && bat "$file"
}

# Search text with ripgrep, select matching file with fzf, then open in VS Code.
# Usage:
#   rgf keyword
rgf() {
  local query file

  query="$1"

  if [ -z "$query" ]; then
    echo "Usage: rgf <search-term>"
    return 1
  fi

  file=$(rg -l --hidden --glob '!.git' "$query" | fzf --preview "rg -n --color=always '$query' {}")
  [ -n "$file" ] && code "$file"
}

# Create a new Git branch with a clean feature prefix.
# Usage:
#   feature user-auth
# Creates:
#   feature/user-auth
feature() {
  git switch -c "feature/$1"
}

# Create a bugfix branch.
# Usage:
#   fix login-error
# Creates:
#   fix/login-error
fix() {
  git switch -c "fix/$1"
}

# Quick commit add-all with message.
# Usage:
#   gac "commit message"
gac() {
  git add . && git commit -m "$1"
}

# Create a simple project tree summary useful for Codex or README work.
# Usage:
#   ctx
ctx() {
  echo "## Current directory"
  pwd
  echo
  echo "## Git status"
  git status -sb 2>/dev/null
  echo
  echo "## Project structure"
  eza --tree --level=2 --icons=auto --group-directories-first --git-ignore
  echo
  echo "## Important files"
  fd "README|package.json|pyproject.toml|requirements.txt|Dockerfile|docker-compose|Makefile|.env.example" --hidden --exclude .git
}

# Start a simple local static server.
# Usage:
#   serve
#   serve 3000
serve() {
  local port="${1:-8000}"
  python3 -m http.server "$port"
}

# Kill a process using a port.
# Usage:
#   killport 3000
killport() {
  local port="$1"

  if [ -z "$port" ]; then
    echo "Usage: killport <port>"
    return 1
  fi

  local pids
  pids=$(lsof -ti tcp:"$port")

  if [ -z "$pids" ]; then
    echo "No process found on port $port"
    return 0
  fi

  echo "$pids" | xargs kill -9
}

# Delete merged local branches.
# Usage:
#   gclean
gclean() {
  local branches
  branches=$(git branch --merged | grep -v "\*" | grep -v " main$" | grep -v " master$")

  if [ -z "$branches" ]; then
    echo "No merged branches to delete."
    return 0
  fi

  echo "$branches" | xargs -n 1 git branch -d
}

# Create a dated Markdown note in the current directory.
# Usage:
#   note "idea-title"
# Creates:
#   2026-06-23-idea-title.md
note() {
  local title="$1"

  if [ -z "$title" ]; then
    echo "Usage: note <title>"
    return 1
  fi

  local slug
  slug=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/-\+/-/g' | sed 's/^-//;s/-$//')

  local file
  file="$(date +%Y-%m-%d)-$slug.md"

  touch "$file"
  code "$file"
}

# Create a basic README skeleton.
# Usage:
#   readme
readme() {
  command cat > README.md <<'EOF'
# Project Name

## Problem

What problem does this solve?

## Demo

Add screenshots, video, or deployed link.

## Features

- Feature 1
- Feature 2
- Feature 3

## Tech Stack

- Frontend:
- Backend:
- Database:
- AI/LLM:

## Architecture

Describe the main components.

## Setup

```bash
# install dependencies
# run locally
```

## Roadmap

- [ ] MVP
- [ ] Better evaluation
- [ ] Deployment
- [ ] Write-up

## Notes

What did you learn while building this?
EOF

  code README.md
}
