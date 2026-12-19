# Qiaomu Homebrew Tap

向阳乔木（[@joeseesun](https://github.com/joeseesun)）全系列 macOS 客户端的官方 Homebrew Tap。

Official Homebrew Tap for macOS desktop apps built by Qiaomu ([@joeseesun](https://github.com/joeseesun)).

## 快速安装 / Quick Install

```bash
# 1. 添加 Tap（只需执行一次）
brew tap joeseesun/tap

# 2. 按需安装任意应用
brew install --cask sip
brew install --cask rockshot
brew install --cask subcast
brew install --cask capwise
brew install --cask joka
brew install --cask podbay
brew install --cask jot
brew install --cask qiaomu-kindle
```

或者不先 `tap`，直接一行安装：

```bash
brew install --cask joeseesun/tap/rockshot
```

> 使用 Homebrew 7.x 首次安装第三方 Tap 时，如提示未信任 Tap，执行 `brew trust joeseesun/tap` 即可。

## 应用列表 / Available Casks

| Cask | 应用 | 架构 | 内置 CLI | 简介 | 官网 |
|---|---|---|---|---|---|
| `sip` | **细品 Sip** | Apple Silicon & Intel | — | RSS、播客、电子书与网页剪藏 | [sip.qiaomu.ai](https://sip.qiaomu.ai/) |
| `rockshot` | **Rockshot** | Universal | `rockshot` | 截图、标注、录屏与剪贴板历史工作台 | [rockshot.qiaomu.ai](https://rockshot.qiaomu.ai/) |
| `subcast` | **声渡 SubCast** | Apple Silicon & Intel | — | 海外播客与 YouTube 双语字幕、精读与 AI 问答 | [subcast.qiaomu.ai](https://subcast.qiaomu.ai/) |
| `capwise` | **灵录 Capwise** | Apple Silicon & Intel | — | 免费开源 Mac 录屏与 AI 剪辑、双语字幕工作台 | [capwise.qiaomu.ai](https://capwise.qiaomu.ai/) |
| `joka` | **Joka** | Apple Silicon & Intel | — | 快捷键 `⌥⌘P` 将选中文字一键变成高清文字海报 | [joka.qiaomu.ai](https://joka.qiaomu.ai/) |
| `podbay` | **泊声 Podbay** | Apple Silicon | `podbay` | 全流程原生 macOS 播客录音、转写与文稿式精剪工作台 | [podbay.qiaomu.ai](https://podbay.qiaomu.ai/) |
| `jot` | **乔木闪记 Jot** | Universal | — | 快捷键把想法、选中文字、截图与文件收进 Markdown / Obsidian | [jot.qiaomu.ai](https://jot.qiaomu.ai/) |
| `qiaomu-kindle` | **乔木 Kindle 助手** | Apple Silicon & Intel | — | 文章与电子书中英对照翻译并通过 Wi-Fi 推送到 Kindle | [kindle.qiaomu.ai](https://kindle.qiaomu.ai/) |

> 安装 `rockshot` 或 `podbay` 后，其内置命令行工具会自动链接到 Homebrew `PATH`，可直接在终端运行 `rockshot` / `podbay`。

## 更新与卸载 / Upgrade & Uninstall

```bash
# 更新某个应用（已启用应用内自动更新，如需强制用 brew 覆盖请加 --greedy）
brew upgrade --cask joeseesun/tap/<app>

# 卸载应用
brew uninstall --cask joeseesun/tap/<app>

# 彻底卸载并清理偏好与缓存
brew uninstall --cask --zap joeseesun/tap/<app>
```

## 自动同步机制 / Auto-Sync

本仓库通过 [`.github/workflows/sync-casks.yml`](.github/workflows/sync-casks.yml) 自动与各应用 GitHub Releases 保持同步：

- **定时巡检**：每 2 小时自动检测 7 个上游仓库最新正式版并更新版本号与 SHA256。
- **发版即时触发**：上游项目发布新 Release 后，可在本地或 CI 中执行一行立即同步：

```bash
gh workflow run sync-casks.yml -R joeseesun/homebrew-tap -f app=rockshot
```

## 更多链接

- 乔木推荐与工具导航：[tuijian.qiaomu.ai](https://tuijian.qiaomu.ai/)
- X (Twitter)：[@vista8](https://x.com/vista8)
- GitHub：[@joeseesun](https://github.com/joeseesun/)
