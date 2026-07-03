return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        integrations = {
          treesitter = true,
          native_lsp = { enabled = true },
          semantic_tokens = true,
        },
        highlight_overrides = {
          all = function(colors)
            return {
              ["@function.call"] = { fg = colors.blue },
              ["@method.call"] = { fg = colors.blue },
            }
          end,
        },
      })
      vim.cmd.colorscheme("catppuccin")
    end,
  },
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
}
