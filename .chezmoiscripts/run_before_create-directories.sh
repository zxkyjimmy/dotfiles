#!/usr/bin/env bash
set -eu

mkdir -p \
  "${XDG_CACHE_HOME:-$HOME/.cache}/zsh" \
  "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/site-functions" \
  "${XDG_STATE_HOME:-$HOME/.local/state}/zsh"
