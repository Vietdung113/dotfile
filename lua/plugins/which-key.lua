-- lua/plugins/which-key.lua
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 300 -- Popup appears after 300ms
  end,
  opts = {
    -- Optional: your preferred style (classic, modern, or helix)
    preset = "classic", 
    -- If using default Mac Terminal, icons might look broken unless 
    -- you have Nerd Fonts installed as discussed before.
  },
}
