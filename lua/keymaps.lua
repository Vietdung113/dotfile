-- Di chuyển giữa các buffer (file đang mở)
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "Prev buffer" })

-- Đóng buffer hiện tại
vim.keymap.set("n", "<leader>x", ":bdelete<CR>", { desc = "Close buffer" })
