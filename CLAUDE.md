# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is an AstroNvim v5 user configuration for Neovim, focused on TypeScript/React development with TailwindCSS, GitHub Copilot, and Lua support. It uses **lazy.nvim** for plugin management.

## Architecture

**Entry flow:** `init.lua` (bootstraps lazy.nvim) → `lua/lazy_setup.lua` (orchestrates loading) → imports `astronvim.plugins`, then `lua/community.lua`, then `lua/plugins/*.lua` → `lua/polish.lua` (final tweaks)

**Key configuration modules in `lua/plugins/`:**
- `astrocore.lua` — Vim options, keymaps, filetype detection, large-file handling
- `astrolsp.lua` — LSP server configs, format-on-save rules, disabled formatters list
- `astroui.lua` — Colorscheme (`gruvbox-baby`), highlight overrides, statusline config
- `mason.lua` — Auto-installed tools via mason-tool-installer (`prettierd`, `eslint-lsp`)
- `user.lua` — Custom plugins (gruvbox-baby theme, next-intl.nvim, snacks dashboard)
- `community.lua` — AstroCommunity packs (lua, json, markdown, typescript, tailwindcss, copilot)

**Disabled templates:** `treesitter.lua` and `none-ls.lua` are guarded with `if true then return {} end`. Remove the guard line to activate.

## Conventions

- All plugin specs go in `lua/plugins/` and are auto-imported by lazy.nvim
- Community packs (`astrocommunity.pack.*`) provide pre-configured language ecosystems — prefer these over manual LSP/treesitter setup
- `opts` tables are merged with defaults; use functions to access parent opts
- Keymaps with only a `desc` key register as which-key groups
- Post-startup customization goes in `lua/polish.lua`

## Code Style

Configured in `.stylua.toml`: 120-char line width, 2-space indent, double quotes, collapse simple statements. Lua LSP formatting is disabled (external formatter preferred).
