# Python path
if [[ -n "$HOMEBREW_PREFIX" ]]; then
  path+=("$HOMEBREW_PREFIX/opt/python/libexec/bin")
fi

# Conda
if [[ -r "${HOMEBREW_PREFIX:-/opt/homebrew}/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]]; then
  source "${HOMEBREW_PREFIX:-/opt/homebrew}/Caskroom/miniconda/base/etc/profile.d/conda.sh"
fi
