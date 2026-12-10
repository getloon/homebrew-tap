# Homebrew Tap for Loon

Official Homebrew tap for [Loon](https://loon.pab.dev) — local-first visual curation for designers and their AI agents.

## Install `loon` CLI & MCP Server

```bash
brew install paul-bokelman/tap/loon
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
