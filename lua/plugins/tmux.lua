return {
  'alexghergh/nvim-tmux-navigation',
  config = function()
    local nvim_tmux_nav = require('nvim-tmux-navigation')
    nvim_tmux_nav.setup({
      disable_when_zoomed = true,
    })
    vim.keymap.set('n', '<M-h>', nvim_tmux_nav.NvimTmuxNavigateLeft, { desc = 'Navigate Left (nvim/tmux)' })
    vim.keymap.set('n', '<M-j>', nvim_tmux_nav.NvimTmuxNavigateDown, { desc = 'Navigate Down (nvim/tmux)' })
    vim.keymap.set('n', '<M-k>', nvim_tmux_nav.NvimTmuxNavigateUp, { desc = 'Navigate Up (nvim/tmux)' })
    vim.keymap.set('n', '<M-l>', nvim_tmux_nav.NvimTmuxNavigateRight, { desc = 'Navigate Right (nvim/tmux)' })
  end,
}
