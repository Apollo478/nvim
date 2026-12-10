
# Neovim Configuration

My personal Neovim configuration, built on top of [LazyVim](https://github.com/LazyVim/LazyVim).

The goal is to keep a minimal, keyboard-driven development environment.

## Features

- **Plugin manager:** lazy.nvim
- **LSP:** Mason + nvim-lspconfig
- **Completion:** nvim-cmp / LazyVim completion
- **Fuzzy finding:** Telescope
- **Syntax highlighting:** Treesitter
- **Navigation:** Harpoon 2
- **Debugging:** nvim-dap + GDB
- **Git:** vim-fugitive
- **Diagnostics:** Trouble
- **Undo history:** Undotree
- **Colorschemes:** Rose Pine and Tokyo Night

## Keybindings

| Key | Action |
|---|---|
| `<Space>pv` | Open netrw |
| `<Space>pf` | Find files |
| `Ctrl+p` | Find Git files |
| `<Space>ps` | Search text |
| `<Space>a` | Add file to Harpoon |
| `Ctrl+e` | Open Harpoon menu |
| `<Space>gs` | Git status |
| `<Space>u` | Toggle Undotree |
| `<Space>xx` | Toggle diagnostics |
| `gd` | Go to definition |
| `gu` | Find references |
| `vrn` | Rename symbol |

## Installation

```bash
git clone https://github.com/Apollo478/nvim.git ~/.config/nvim
nvim
```

Lazy.nvim will automatically install the configured plugins.

## Structure

```text
.
├── init.lua
├── lazy-lock.json
└── lua/
    ├── config/
    └── plugins/
```

This configuration is personal and evolves alongside my development workflow.
