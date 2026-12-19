# Keep commands with a literal credential out of zsh's history file. "$TOKEN" style
# is still saved. Atuin has matching rules in dot_config/atuin/config.toml.
_skip_secret_history() {
  emulate -L zsh
  setopt no_case_match
  local scheme='authorization:[[:space:]]*((bearer|token|basic)[[:space:]]+|pveapitoken=)[a-z0-9]'
  local header='(x-api-key|x-auth-token|private-token):[[:space:]]*[a-z0-9]'
  local private_key="private_?key=[\"']?[a-z0-9+/]{43}="
  [[ "$1" =~ "${scheme}|${header}|${private_key}" ]] && return 1
  return 0
}

autoload -Uz add-zsh-hook
add-zsh-hook zshaddhistory _skip_secret_history
