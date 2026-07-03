# Neovim config

Personal Neovim configuration (Neovim 0.11+, managed with
[lazy.nvim](https://github.com/folke/lazy.nvim)).

## Layout

```
init.lua              leader key, lazy.nvim bootstrap, base options
lua/options.lua       extra options
lua/keymaps.lua       custom keymaps (buffer nav)
lua/plugins/          one file per plugin group (lsp, cmp, telescope, ...)
lazy-lock.json        pinned plugin versions
```

## Install

```sh
git clone git@github.com:Vietdung113/dotfile.git ~/.config/nvim
nvim   # lazy.nvim bootstraps itself and installs plugins on first launch
```

## Highlights

- **Theme:** catppuccin
- **LSP:** nvim-lspconfig + mason (pyright for Python)
- **Completion:** nvim-cmp + LuaSnip
- **Finder:** telescope · **Tree:** nvim-tree · **Syntax:** treesitter
- **Leader:** `<Space>`
