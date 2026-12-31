local augroup = vim.api.nvim_create_augroup("Andrey", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    pattern = "*",
    desc = "Не продолжать комментарии на новой строке",
    callback = function()
        vim.opt_local.formatoptions:remove({ "r", "o" })
    end,
})

vim.api.nvim_create_autocmd({ "InsertEnter", "InsertLeave" }, {
    group = augroup,
    pattern = "*",
    desc = "Скрыть относительные номера строк в режиме вставки",
    callback = function(event)
        if event.event == "InsertEnter" then
            vim.wo.relativenumber = false
        else
            vim.wo.relativenumber = true
        end
    end,
})
