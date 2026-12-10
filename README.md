# Homebrew Tap for Loon

Official Homebrew tap for [Loon](https://loon.pab.dev) — local-first visual curation for designers and their AI agents.

## Install Loon for macOS (App)

```bash
brew install --cask getloon/tap/loon
```

## Install `loon` CLI & MCP Server

```bash
brew install getloon/tap/loon
```

Verify installation:

```bash
loon --version
loon status
```

Configure in Claude Code:

```bash
claude mcp add loon -- loon-mcp
```

## Upgrade

```bash
brew update && brew upgrade loon
```
