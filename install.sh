#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "error: proxy-antigravity only supports macOS" >&2
  exit 1
fi

case "$(uname -m)" in
  arm64) arch="arm64" ;;
  x86_64) arch="amd64" ;;
  *)
    echo "error: unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

repo="tangthinker/proxy-antigravity-macos"
url=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "https://github.com/${repo}/releases/latest")
tag=${url##*/}
pkg="proxy-antigravity_${tag#v}_darwin_${arch}"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/${repo}/releases/download/${tag}/${pkg}.tar.gz" | tar -xz -C "$tmp"

mkdir -p ~/.local/bin
install -m 755 "$tmp/$pkg/proxy-antigravity" ~/.local/bin/proxy-antigravity
xattr -d com.apple.quarantine ~/.local/bin/proxy-antigravity 2>/dev/null || true

proxy="${PROXY:-${ANTIGRAVITY_PROXY:-127.0.0.1:7890}}"
~/.local/bin/proxy-antigravity install --proxy "$proxy" "$@"
