local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local lazy_entry = lazypath .. "/lua/lazy/init.lua"

if not vim.uv.fs_stat(lazy_entry) then
    if vim.fn.executable("git") ~= 1 then
        vim.notify(
            "[andrey] git не найден — lazy.nvim не установить.\n"
                .. "macOS: xcode-select --install\n"
                .. "Linux: установи пакет git.\n"
                .. "Смотри требования в README.",
            vim.log.levels.ERROR
        )
        return
    end

    vim.fn.mkdir(vim.fn.fnamemodify(lazypath, ":h"), "p")

    local result = vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })

    if vim.v.shell_error ~= 0 or not vim.uv.fs_stat(lazy_entry) then
        vim.notify(
            "[andrey] не удалось установить lazy.nvim:\n"
                .. tostring(result)
                .. "\nПроверь сеть/git и требования из README.",
            vim.log.levels.ERROR
        )
        return
    end
end

vim.opt.rtp:prepend(lazypath)

local ok, err = pcall(function()
    require("lazy").setup({
        spec = "andrey.plugins",
        change_detection = { notify = false },
        checker = { enabled = true, notify = false },
    })
end)

if not ok then
    vim.notify(
        "[andrey] lazy.nvim не загрузился: " .. tostring(err) .. "\nСмотри требования в README.",
        vim.log.levels.ERROR
    )
end
