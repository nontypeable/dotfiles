return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = function()
                if vim.fn.executable("make") ~= 1 or vim.fn.executable("cc") ~= 1 then
                    vim.notify_once(
                        "[andrey] make или cc не найдены: fzf-native не собран, поиск будет медленнее",
                        vim.log.levels.WARN
                    )
                    return
                end
                vim.fn.system({ "make" })
                if vim.v.shell_error ~= 0 then
                    vim.notify_once(
                        "[andrey] fzf-native не собрался: :Lazy build telescope-fzf-native.nvim",
                        vim.log.levels.WARN
                    )
                end
            end,
        },
    },
    cmd = "Telescope",
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Найти файлы" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Поиск по содержимому" },
    },

    config = function()
        local actions = require("telescope.actions")

        require("telescope").setup({
            defaults = {
                file_ignore_patterns = { "^%.git/", "^target/", "^node_modules/", "^%.venv/" },
                mappings = {
                    i = {
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<C-u>"] = actions.preview_scrolling_up,
                        ["<C-d>"] = actions.preview_scrolling_down,
                        ["<C-q>"] = actions.send_selected_to_qflist,
                        ["<Esc>"] = actions.close,
                    },
                    n = {
                        ["j"] = actions.move_selection_next,
                        ["k"] = actions.move_selection_previous,
                        ["q"] = actions.close,
                        ["<C-u>"] = actions.preview_scrolling_up,
                        ["<C-d>"] = actions.preview_scrolling_down,
                    },
                },
            },
            pickers = {
                find_files = {
                    hidden = true, -- показывать скрытые файлы
                },
            },
        })

        local ok = pcall(require("telescope").load_extension, "fzf")
        if not ok then
            vim.notify_once(
                "[andrey] fzf-native не собран: :Lazy build telescope-fzf-native.nvim (нужны make/cc)",
                vim.log.levels.WARN
            )
        end
    end,
}
