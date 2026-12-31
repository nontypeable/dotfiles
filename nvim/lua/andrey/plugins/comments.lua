return {
    "numToStr/Comment.nvim",
    config = function()
        require("Comment").setup({
            padding = true,
            toggler = {
                line = "<leader>cc",
                block = "<leader>cb",
            },
        })
    end,
}
