# ============================================================================
# ZSH Functions
# ============================================================================

# ------------------------------
# Directory Navigation
# ------------------------------

# Create directory and cd into it
mkcd() {
  if [ -z "$1" ]; then
    echo "Usage: mkcd <directory>"
    return 1
  fi
  mkdir -p "$@" && cd "$_"
}

# ------------------------------
# Archive Handling
# ------------------------------

# Universal archive extractor
extract() {
  if [ -z "$1" ]; then
    echo "Usage: extract <archive-file>"
    echo "Supported formats: tar.gz, tar.bz2, tar.xz, zip, rar, 7z, gz, bz2, xz"
    return 1
  fi

  if [ ! -f "$1" ]; then
    echo "Error: '$1' is not a valid file"
    return 1
  fi

  case "$1" in
    *.tar.bz2|*.tbz2) tar xjf "$1" ;;
    *.tar.gz|*.tgz)   tar xzf "$1" ;;
    *.tar.xz|*.txz)   tar xJf "$1" ;;
    *.tar)            tar xf "$1" ;;
    *.bz2)            bunzip2 "$1" ;;
    *.gz)             gunzip "$1" ;;
    *.xz)             unxz "$1" ;;
    *.zip)            unzip "$1" ;;
    *.rar)            unrar x "$1" ;;
    *.7z)             7z x "$1" ;;
    *.Z)              uncompress "$1" ;;
    *)                echo "Error: '$1' cannot be extracted via extract()" ;;
  esac
}

# ------------------------------
# System Utilities
# ------------------------------

# Show disk usage of current directory (prettified)
disk-usage() {
  if [ -n "$1" ]; then
    du -sh "$1"/* 2>/dev/null | sort -hr | head -20
  else
    du -sh * 2>/dev/null | sort -hr | head -20
  fi
}

# Show all IP addresses
myip() {
  echo "Public IP:  $(curl -s ifconfig.me)"
  echo "Local IP:   $(ipconfig getifaddr en0 2>/dev/null || echo 'Not connected')"
  echo "Hostname:   $(hostname)"
}

# Find process using a specific port
port() {
  if [ -z "$1" ]; then
    echo "Usage: port <port-number>"
    return 1
  fi
  lsof -i ":$1"
}

# Kill process on specific port
killport() {
  if [ -z "$1" ]; then
    echo "Usage: killport <port-number>"
    return 1
  fi

  local pid=$(lsof -ti ":$1")
  if [ -n "$pid" ]; then
    echo "Killing process $pid on port $1"
    kill -9 "$pid"
  else
    echo "No process found on port $1"
  fi
}

# ------------------------------
# Git Helpers
# ------------------------------

# Show current git branch
current-branch() {
  git branch --show-current 2>/dev/null || echo "Not a git repository"
}

# ------------------------------
# Search
# ------------------------------

# Find files by name (case-insensitive)
ff() {
  if [ -z "$1" ]; then
    echo "Usage: ff <filename-pattern>"
    return 1
  fi

  if command -v fd >/dev/null 2>&1; then
    fd -i "$1"
  else
    find . -iname "*$1*" 2>/dev/null
  fi
}

# ------------------------------
# Misc
# ------------------------------

# Install a global npm tool through mise: nig <package>
nig() {
  if [[ -z "$1" ]]; then
    echo "Usage: nig <npm-package>"
    return 1
  fi
  mise use -g "npm:$1" &&
    echo "To keep it, add \"npm:$1\" to dot_config/mise/config.toml.tmpl in your dotfiles"
}
