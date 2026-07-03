return {
  'akinsho/toggleterm.nvim',
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      -- Xóa dòng open_mapping cũ hoặc để mặc định
      hide_numbers = true,
      shade_terminals = true,
      start_in_insert = true,
      direction = 'float', 
      float_opts = {
        border = 'curved',
      },
    })

    -- Cài đặt phím tắt <leader>t để toggle
    -- 'n' là Normal mode, 't' là Terminal mode (để bấm <leader>t là ẩn được luôn)
    vim.keymap.set({'n', 't'}, '<leader>t', '<cmd>ToggleTerm<cr>', {desc = 'Toggle Terminal'})
  end
}
