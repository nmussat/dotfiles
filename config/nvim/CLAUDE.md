# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Neovim configuration using **lazy.nvim** as the plugin manager. The config is written
entirely in Lua with a modular structure.

## Architecture

- `init.lua` — Entry point: bootstraps lazy.nvim (clones if absent), then loads settings, plugins, and mappings
- `lua/settings.lua` — Core editor options (tabs, search, folding, display)
- `lua/mapping.lua` — Global keymaps and LSP-specific bindings (attached via `LspAttach` autocmd)
- `lua/plugins/` — One file per plugin group; lazy.nvim auto-discovers all files returning a spec table

## Plugin Organization

Plugins are organized into these files under `lua/plugins/`:

| File              | Purpose                                                                                           |
| ----------------- | ------------------------------------------------------------------------------------------------- |
| `lspconfig.lua`   | LSP servers: ts_ls, gopls, jedi_language_server, cssls, html, jsonls, eslint, tailwindcss, ruff   |
| `mason.lua`       | Mason + mason-lspconfig + mason-tool-installer                                                    |
| `cmp.lua`         | Completion (nvim-cmp) with LuaSnip; priority: LSP → snippets → buffer → path                      |
| `formatter.lua`   | conform.nvim: prettier (JS/TS/HTML/CSS/JSON/YAML/MD), stylua (Lua), ruff (Python); format-on-save |
| `treesitter.lua`  | Syntax parsing; 15+ parsers; `:TSUpdate` on plugin update                                         |
| `colorscheme.lua` | Ayu dark theme                                                                                    |
| `lualine.lua`     | Statusline                                                                                        |
| `neotree.lua`     | File tree explorer                                                                                |
| `textobject.lua`  | Extended text objects (arguments, word-column, Python)                                            |
| `utils.lua`       | Misc: fugitive, surround, autopairs, ctrlp, speeddating                                           |

## Key Conventions

- **Adding a plugin**: Create a new file in `lua/plugins/` returning a lazy.nvim spec table, or add to an existing file if closely related.
- **LSP servers**: Installed via Mason (ensure lists in `mason.lua`); mason-lspconfig v2 enables every installed server. Per-server overrides use `vim.lsp.config()` in `lspconfig.lua` (handler tables and `on_attach` there are ignored by v2).
- **Formatting**: Add new formatters to the `formatters_by_ft` table in `formatter.lua`.
- **Keymaps**: Global bindings go in `lua/mapping.lua`; buffer-local LSP bindings go in the `LspAttach` handler there.
- `lazy-lock.json` tracks exact plugin commits — commit this file when intentionally updating plugins.

## Custom TreeSitter Queries

`queries/gotmpl/` contains custom TreeSitter queries for Go templates. Place language-specific query overrides in `queries/<language>/`.

## Notable Settings

- Python provider: `/Users/nicolasm/.pyenv/versions/py-neovim/bin/python` (machine-specific; avoid changing)
- Tabs: 4 spaces, expandtab
- `updatetime`: 100ms (affects CursorHold diagnostics)
