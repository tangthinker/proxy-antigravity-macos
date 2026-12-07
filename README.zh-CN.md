# proxy-antigravity-macos

**简体中文** | [English](README.md)

[![Release](https://img.shields.io/github/v/release/tangthinker/proxy-antigravity-macos?sort=semver)](https://github.com/tangthinker/proxy-antigravity-macos/releases)
[![Release workflow](https://img.shields.io/github/actions/workflows/release.yml/badge.svg)](https://github.com/tangthinker/proxy-antigravity-macos/actions/workflows/release.yml)
[![Go version](https://img.shields.io/github/go-mod/go-version/tangthinker/proxy-antigravity-macos)](go.mod)
[![License: GPL-3.0](https://img.shields.io/badge/license-GPL--3.0-blue)](LICENSE)

在 macOS 上让 Google Antigravity 单独走本地 HTTP/SOCKS5 代理，**无需开启 TUN 模式**、不需要 root、不修改系统代理。

```text
Antigravity.app
├── Chromium（窗口、内嵌浏览器）──(--proxy-server)──► 127.0.0.1:7890 ──► 外网
└── language_server（Go）      ──(HTTPS_PROXY)─────► 127.0.0.1:7890 ──► 外网
```

## 一键安装

要求：macOS 12+、已安装 `/Applications/Antigravity.app`、本地代理已开启（默认 `127.0.0.1:7890`）：

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/install.sh | bash
```

如需指定其他端口或协议：

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/install.sh | bash -s -- --proxy socks5://127.0.0.1:1080
```

## 使用

1. 如 Antigravity 正在运行，先完全退出。
2. 从 `~/Applications` 或 Spotlight 打开 **Antigravity Proxy**（建议固定到 Dock），或在终端运行：

   ```bash
   ~/.local/bin/proxy-antigravity run --restart
   ```

3. 检查代理与实时连接状态：

   ```bash
   ~/.local/bin/proxy-antigravity doctor
   ```

## 一键卸载

自动清理 `~/.zshrc` 条件块（先备份）、`~/Applications/Antigravity Proxy.app` 以及 `~/.local/bin/proxy-antigravity`：

```bash
curl -fsSL https://raw.githubusercontent.com/tangthinker/proxy-antigravity-macos/main/uninstall.sh | bash
```

## 工作原理

1. **`~/.zshrc` 条件注入**：仅当 `ANTIGRAVITY_RESOLVING_ENVIRONMENT=1`（Antigravity 拉起 `language_server` 前的环境探测）时导出 `HTTP_PROXY` / `HTTPS_PROXY` / `ALL_PROXY` / `NO_PROXY`，平时打开终端完全直连不受影响。
2. **`~/Applications/Antigravity Proxy.app` 启动器**：同时注入代理环境变量和 `--proxy-server` / `--proxy-bypass-list`（显式绕过 loopback，保证本地 Hub UI 正常加载）。

## 常用命令与源码构建

| 命令 | 说明 |
|---|---|
| `proxy-antigravity install [--proxy URL]` | 写入 `~/.zshrc` 条件块并生成 `Antigravity Proxy.app` |
| `proxy-antigravity run [--restart] [--dry-run]` | 通过包装 App 启动（`--restart` 会先退出旧实例） |
| `proxy-antigravity doctor` | 检查代理连通性、安装状态与 `language_server` 连接 |
| `proxy-antigravity env` | 输出 `export` 语句，可 `eval` 到当前 shell |
| `proxy-antigravity uninstall` | 移除 `~/.zshrc` 条件块与包装 App |

从源码构建：

```bash
git clone git@github.com:tangthinker/proxy-antigravity-macos.git && cd proxy-antigravity-macos
make build && ./bin/proxy-antigravity install
```

## 许可证

GPL-3.0，见 [LICENSE](LICENSE)。
