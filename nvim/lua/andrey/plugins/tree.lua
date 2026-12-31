return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons",
        },
        cmd = "Neotree",
        keys = {
            { "<leader>`", "<cmd>Neotree toggle<CR>", desc = "Показать/скрыть neo-tree" },
        },
        config = function()
            require("neo-tree").setup({
                close_if_last_window = true,
                enable_git_status = false,
                window = {
                    position = "right",
                    width = 35,
                },
                filesystem = {
                    follow_current_file = {
                        enabled = true,
                    },
                    use_libuv_file_watcher = true,
                    hijack_netrw_behavior = "disabled",
                },
            })
        end,
    },
}
