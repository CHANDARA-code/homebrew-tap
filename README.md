# CHANDARA-code/homebrew-tap

Official Homebrew tap for [**a2a-panel**](https://github.com/CHANDARA-code/a2a-panel) — the lightweight Rust + Tauri v2 desktop app & CLI for multi-agent orchestration with Claude Code, Antigravity, Codex, Free Claude Code, 9Router, LiteLLM, and Ollama.

## Install

```bash
# Stable release
brew install --cask CHANDARA-code/tap/a2a-panel

# Beta / release candidate
brew install --cask CHANDARA-code/tap/a2a-panel-beta
```

The app is not signed. If macOS refuses to open it, run once:

```bash
xattr -dr com.apple.quarantine "/Applications/A2A Panel.app"
```

## Update

```bash
a2a-panel update
```

Needs 0.7.0 or newer. From an older version: `brew update && brew upgrade --cask a2a-panel`. Then quit A2A Panel and open it again.

## Change from beta to stable

Your accounts, settings and tasks stay.

```bash
brew uninstall --cask a2a-panel-beta
brew install --cask CHANDARA-code/tap/a2a-panel
```

Casks in `Casks/` come from the GitHub Releases of `CHANDARA-code/a2a-panel`.
