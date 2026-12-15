# dracula-neovim

A [Dracula](https://draculatheme.com) colorscheme for Neovim, written in Lua.

Covers Neovim's built-in highlights: editor UI, syntax, Treesitter, LSP,
diagnostics, diff, spell, and the terminal palette. Also covers the extra
captures in [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
queries. Works with [fidget.nvim](https://github.com/j-hui/fidget.nvim) out of
the box. Colours [which-key.nvim](https://github.com/folke/which-key.nvim)
icons. Optional
[mini.icons](https://github.com/echasnovski/mini.icons) highlights.

## Install

Install with Neovim's built-in `vim.pack` (Neovim 0.12+):

```lua
vim.pack.add({ "https://github.com/evictedcucumber/dracula-neovim" })
```

## Use

```lua
vim.cmd.colorscheme("dracula")
```

For mini.icons highlights, call `setup` before loading the colorscheme. If
mini.icons isn't installed, the colorscheme warns and loads without them.

```lua
require("dracula").setup({ mini_icons = true })
vim.cmd.colorscheme("dracula")
```

The colours are in `lua/dracula/palette.lua`: `require("dracula.palette")`.
