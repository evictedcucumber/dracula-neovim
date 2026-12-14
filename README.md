# dracula-neovim

A [Dracula](https://draculatheme.com) colorscheme for Neovim, written in Lua.

Covers Neovim's built-in highlights only: editor UI, syntax, Treesitter, LSP,
diagnostics, diff, spell, and the terminal palette. No plugin highlights.

## Install

Add this repository to your runtime path with any plugin manager, or with the
built-in `vim.pack` (Neovim 0.12+):

```lua
vim.pack.add({ "https://github.com/evictedcucumber/dracula-neovim" })
```

## Use

```lua
vim.cmd.colorscheme("dracula")
```

The colours are in `lua/dracula/palette.lua`: `require("dracula.palette")`.
