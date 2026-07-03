return {
    "nvim-telescope/telescope.nvim",
    branch = 'master',
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local telescope = require("telescope")
        local builtin = require("telescope.builtin")
        local actions = require("telescope.actions")

        -- Hàm bổ trợ để mở file và focus nvim-tree
        local open_with_nvim_tree = function(prompt_bufnr)
            actions.select_default(prompt_bufnr) -- Mở file trước
            local nvim_tree_lib = require("nvim-tree.lib")
            local view = require("nvim-tree.view")

            -- Nếu nvim-tree đang mở, nhảy đến file đó
            if view.is_visible() then
                require("nvim-tree.api").tree.find_file()
            end
        end

        telescope.setup({
            defaults = {
                mappings = {
                    i = {
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<esc>"] = actions.close,
                        -- Tự động sync tree khi nhấn Enter trong mode Insert
                        ["<CR>"] = open_with_nvim_tree,
                    },
                    n = {
                        ["j"] = actions.move_selection_next,
                        ["k"] = actions.move_selection_previous,
                        -- Tự động sync tree khi nhấn Enter trong mode Normal
                        ["<CR>"] = open_with_nvim_tree,
                    },
                },
            },
        })

        -- --- Keymaps cơ bản ---
        vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
        vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
        vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
        vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

        -- --- LSP Keymaps (chỉ dùng telescope cho tìm kiếm, không ghi đè gd/gr/gi) ---
        vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "LSP Diagnostics" })
        vim.keymap.set("n", "<leader>ds", builtin.lsp_document_symbols, { desc = "LSP Document Symbols" })
    end,
}
