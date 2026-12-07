#!/usr/bin/env bash
set -euo pipefail

bin=$(command -v proxy-antigravity || echo ~/.local/bin/proxy-antigravity)

if [[ -x "$bin" ]]; then
  "$bin" uninstall "$@"
else
  rm -rf ~/Applications/"Antigravity Proxy.app"
  if [[ -f ~/.zshrc ]] && grep -q "# >>> antigravity-proxy >>>" ~/.zshrc; then
    cp ~/.zshrc ~/.zshrc.bak-$(date +%Y%m%d-%H%M%S)
    sed -i "" '/^# >>> antigravity-proxy >>>$/,/^# <<< antigravity-proxy <<</d' ~/.zshrc
  fi
fi

rm -f ~/.local/bin/proxy-antigravity
