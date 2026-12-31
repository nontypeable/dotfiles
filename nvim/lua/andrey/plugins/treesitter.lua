local function has(cmd)
    return vim.fn.executable(cmd) == 1
end

local function toolchain_ok()
    return has("tree-sitter") and has("cc")
end

-- C, Lua, Markdown, Vim, Vimdoc и Query уже встроены в Neovim 0.12
local parsers = {
    "python",
    "cpp",
    "go",
    "bash",
    "json",
    "yaml",
    "toml",
    "markdown_inline",
}

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,

    build = function()
        if not toolchain_ok() then
            vim.notify_once("[andrey] tree-sitter-cli или cc не найдены: парсеры не обновятся", vim.log.levels.WARN)
            return
        end
        vim.cmd("TSUpdate")
    end,

    init = function()
        -- Если тулчейна нет, пропускаем установку; см. требования в README.
        if not toolchain_ok() then
            return
        end
        require("nvim-treesitter").install(parsers)
    end,

    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "c",
                "cpp",
                "lua",
                "python",
                "go",
                "bash",
                "sh",
                "json",
                "yaml",
                "toml",
                "markdown",
                "vim",
                "vimdoc",
                "query",
            },
            callback = function(ev)
                local ft = vim.bo[ev.buf].filetype
                local lang = vim.treesitter.language.get_lang(ft) or ft
                if #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".so", false) == 0 then
                    vim.notify_once("[andrey] нет парсера " .. lang .. ": :TSInstall " .. lang, vim.log.levels.WARN)
                    return
                end
                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end,
}
