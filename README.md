# proxy-antigravity-macos

[简体中文](README.zh-CN.md) | **English**

[![Release](https://img.shields.io/github/v/release/tangthinker/proxy-antigravity-macos?sort=semver)](https://github.com/tangthinker/proxy-antigravity-macos/releases)
[![Release workflow](https://img.shields.io/github/actions/workflows/release.yml/badge.svg)](https://github.com/tangthinker/proxy-antigravity-macos/actions/workflows/release.yml)
[![Go version](https://img.shields.io/github/go-mod/go-version/tangthinker/proxy-antigravity-macos)](go.mod)
[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue)](LICENSE)

Route Google Antigravity through a local HTTP/SOCKS5 proxy on macOS **without enabling TUN mode**, root access, or a system-wide proxy.

```text
Antigravity.app
├── Chromium (window, webviews) ──(--proxy-server)──► 127.0.0.1:7890 ──► internet
└── language_server (Go)        ──(HTTPS_PROXY)─────► 127.0.0.1:7890 ──► internet
```

## One-Click Install

Requires macOS 12+, `/Applications/Antigravity.app`, and a local proxy (default `127.0.0.1:7890`):

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/install.sh | bash
```

Use a custom proxy port/scheme:

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/install.sh | bash -s -- --proxy socks5://127.0.0.1:1080
```

## Usage

1. Quit Antigravity if it is running.
2. Open **Antigravity Proxy** from `~/Applications` / Spotlight (recommended: pin it to the Dock), or run:

   ```bash
   ~/.local/bin/proxy-antigravity run --restart
   ```

3. Verify the proxy and live connections:

   ```bash
   ~/.local/bin/proxy-antigravity doctor
   ```

## One-Click Uninstall

Removes the `~/.zshrc` managed block (backing up `~/.zshrc` first), `~/Applications/Antigravity Proxy.app`, and `~/.local/bin/proxy-antigravity`:

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/uninstall.sh | bash
```

## How It Works

1. **`~/.zshrc` conditional block**: exports `HTTP_PROXY` / `HTTPS_PROXY` / `ALL_PROXY` / `NO_PROXY` only when `ANTIGRAVITY_RESOLVING_ENVIRONMENT=1` (the probe Antigravity runs before spawning `language_server`), so normal terminal sessions stay direct.
2. **`~/Applications/Antigravity Proxy.app` wrapper**: launches Antigravity with both the proxy env vars and `--proxy-server` / `--proxy-bypass-list` (loopback bypassed so the local UI works).

## CLI Reference & Build from Source

| Command | Description |
|---|---|
| `proxy-antigravity install [--proxy URL]` | Update `~/.zshrc` and create `Antigravity Proxy.app` |
| `proxy-antigravity run [--restart] [--dry-run]` | Launch via the wrapper (`--restart` quits a running instance first) |
| `proxy-antigravity doctor` | Check proxy reachability, install state, and live `language_server` connections |
| `proxy-antigravity env` | Print `export` statements for shell `eval` |
| `proxy-antigravity uninstall` | Remove the `~/.zshrc` block and wrapper app |

Build from source:

```bash
git clone git@github.com:tangthinker/proxy-antigravity-macos.git && cd proxy-antigravity-macos
make build && ./bin/proxy-antigravity install
```

## License

GPL-3.0. See [LICENSE](LICENSE).
