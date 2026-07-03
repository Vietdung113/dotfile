-- 1. Leader Key (Must be first)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable netrw (phải đặt trước khi load plugin)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 2. Bootstrap Lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 3. Load Plugins
require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
})

-- 4. Basic Options
vim.o.number = true
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.termguicolors = true
vim.opt.clipboard = "unnamedplus"

-- 5. Import các file cấu hình khác (QUAN TRỌNG)
require("keymaps")
require("options") -- Nếu bạn có file options.lua riêng
