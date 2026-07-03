return {
    -- Render markdown in Neovim buffer
    {
        'MeanderingProgrammer/render-markdown.nvim',
        dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
        opts = {
            code = {
                sign = true,
                width = 'block',
                right_pad = 1,
                language_pad = 1,
            },
            heading = {
                sign = true,
                icons = { '󰲡 ', '󰲣 ', '󰲥 ', '󰲧 ', '󰲩 ', '󰲫 ' },
            },
        },
    },
    -- Browser preview with Mermaid support
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        build = function() vim.fn["mkdp#util#install"]() end,
        init = function()
            vim.g.mkdp_filetypes = { "markdown" }
            -- Enable Mermaid support
            vim.g.mkdp_preview_options = {
                mermaid = {},
                disable_sync_scroll = 0,
                sync_scroll_type = 'middle',
            }
            -- Auto-refresh on save
            vim.g.mkdp_refresh_slow = 0
            -- Open preview in new browser tab
            vim.g.mkdp_browser = ''
            -- Echo preview page URL
            vim.g.mkdp_echo_preview_url = 1
        end,
        keys = {
            { "<leader>mp", "<cmd>MarkdownPreview<cr>", desc = "Markdown Preview" },
            { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>", desc = "Markdown Preview Stop" },
            { "<leader>mt", "<cmd>MarkdownPreviewToggle<cr>", desc = "Markdown Preview Toggle" },
        },
    },
}
