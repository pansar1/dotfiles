# ============================================================================
# ZSH Aliases
# ============================================================================

# ------------------------------
# Modern CLI Tool Replacements
# ------------------------------

# Use eza instead of ls (modern, colorful, git-aware)
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons --group-directories-first'
  alias ll='eza --icons --group-directories-first -l'
  alias la='eza --icons --group-directories-first -la'
fi

# Use bat instead of cat (syntax highlighting)
if command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
fi

# Use trash instead of rm (safety first!)
if command -v trash >/dev/null 2>&1; then
  alias rm='trash'
  alias rmf='/bin/rm'  # force real rm if needed (use carefully!)
fi

# ------------------------------
# Git
# ------------------------------

alias g='git'
alias gs='git status'
alias gl='git log'
alias gmain='git checkout main'
alias grb='git rebase'

# Push/Pull (with fun aliases!)
alias yoink='git pull'
alias yeet='git push'
alias gpu='git push'

# ------------------------------
# pnpm
# ------------------------------

# Not pnx: pnpm ships a command with that name.
alias px='pnpm nx'
alias psa='pnpm start:app'
alias pin='pnpm install'

# ------------------------------
# Tools
# ------------------------------

alias m='mise'
alias as='atuin search'

# ------------------------------
# Directory Navigation
# ------------------------------

alias ..='cd ..'
alias ...='cd ../..'

# ------------------------------
# Shell
# ------------------------------

# Show PATH entries one per line
alias path='echo $PATH | tr ":" "\n"'

# Reload shell
alias reload='exec zsh'

# Edit the shell config
alias aliases='code $DOTFILES_DIR/topics/zsh/aliases.zsh'
alias zshrc='code $DOTFILES_DIR/dot_zshrc.tmpl'

# Show where this Mac differs from the dotfiles, like terraform plan
alias dotplan="$HOME/.dotfiles/scripts/dot plan"
# Fix what dotplan lists, after asking, and show what changed or failed
alias dotapply="$HOME/.dotfiles/scripts/dot apply"
