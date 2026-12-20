# Generate completion atomically.
_generate_completion() {
  local target="$1"
  shift

  local tmp
  tmp=$(mktemp "${target:h}/.${target:t}.XXXXXX") || return 1

  if "$@" >| "$tmp" && [[ -s "$tmp" ]]; then
    mv -f "$tmp" "$target" && return 0
  fi

  rm -f "$tmp"
  return 1
}

# Refresh completion when the executable is updated.
_refresh_completion() {
  local tool="$1"
  shift

  (( $+commands[$tool] )) || return 0

  local executable="${commands[$tool]}"
  local target="${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions/_${tool}"

  if [[ ! -s "$target" ]]; then
    _generate_completion "$target" "$executable" "$@"
  elif [[ "$executable" -nt "$target" ]]; then
    _generate_completion "$target" "$executable" "$@" \
      </dev/null >/dev/null 2>&1 &!
  fi
}

_refresh_completion uv generate-shell-completion zsh
_refresh_completion uvx --generate-shell-completion zsh
_refresh_completion rustup completions zsh
_refresh_completion herdr completion zsh
_refresh_completion mise completion zsh
_refresh_completion codex completion zsh
_refresh_completion rex completion zsh
_refresh_completion leaf --auto-complete zsh:dump
_refresh_completion tv init zsh
