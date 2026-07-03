return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    lazy = false,
    priority = 900,
    init = function()
      -- Add queries to runtime path BEFORE plugin loads
      local ts_path = vim.fn.stdpath("data") .. "/lazy/nvim-treesitter"
      vim.opt.runtimepath:prepend(ts_path .. "/runtime")
    end,
    config = function()
      -- Enable treesitter highlighting
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "python", "lua", "vim", "json", "yaml", "toml", "markdown", "javascript", "typescript" },
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
