# dracula-neovim

A [Dracula](https://draculatheme.com) colorscheme for Neovim, written in Lua.

Covers Neovim's built-in highlights: editor UI, syntax, Treesitter, LSP,
diagnostics, diff, spell, and the terminal palette. Also covers the extra
captures in [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
queries.

Highlights for these plugins are optional:
[mini.icons](https://github.com/echasnovski/mini.icons),
[mini.statusline](https://github.com/echasnovski/mini.statusline),
[harpoon](https://github.com/evictedcucumber/harpoon), and
[fzf-lua](https://github.com/ibhagwan/fzf-lua).

## Install

Requires Neovim 0.13 or later. Install with the built-in `vim.pack`:

```lua
vim.pack.add({ "https://github.com/evictedcucumber/dracula-neovim" })
```

## Use

```lua
vim.cmd.colorscheme("dracula")
```

For mini.icons, mini.statusline, harpoon, or fzf-lua highlights, call `setup`
before loading the colorscheme. If an enabled plugin isn't installed, the
colorscheme warns and skips that plugin's highlights.

```lua
require("dracula").setup({
  mini_icons = true,
  mini_statusline = true,
  harpoon = true,
  fzf_lua = true,
})
vim.cmd.colorscheme("dracula")
```

The colours are in `lua/dracula/palette.lua`: `require("dracula.palette")`.

## Develop

Enter the dev shell with `nix develop`, then run `just --list` to see the
recipes for formatting and testing.
