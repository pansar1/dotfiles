# ============================================================================
# Zoxide - smart directory navigation, initialized in zshrc
# ============================================================================
#   z foo          # jump to the highest ranked directory matching foo
#   z foo bar      # ...matching foo and bar
#   zi foo         # pick from the matches with fzf

export _ZO_DATA_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zoxide"

# Echo the matched directory before navigating
export _ZO_ECHO=1

# Directories zoxide should not track
export _ZO_EXCLUDE_DIRS="${HOME}/.Trash:${HOME}/Library"

# Total score at which old entries start to age out
export _ZO_MAXAGE=10000

# Clear zoxide database (use carefully!)
zoxide-clear() {
  echo "⚠️  This will clear your entire zoxide database!"
  echo -n "Are you sure? (yes/no): "
  read answer
  if [[ "$answer" == "yes" ]]; then
    rm -f "${_ZO_DATA_DIR}"/db.{txt,zo}
    echo "✓ Zoxide database cleared"
  else
    echo "Cancelled"
  fi
}
