return {
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-path",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")

            cmp.setup({
                completion = {
                    autocomplete = false,
                },
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-Space>"] = cmp.mapping.complete(), -- Открыть меню автодополнения
                    ["<C-e>"] = cmp.mapping.abort(), -- Закрыть меню автодополнения
                    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Подтвердить выбранный пункт
                    ["<C-y>"] = cmp.mapping.confirm({ select = true }), -- Подтвердить выбранный пункт
                    ["<C-k>"] = cmp.mapping.select_prev_item(), -- Выбрать пункт выше
                    ["<C-j>"] = cmp.mapping.select_next_item(), -- Выбрать пункт ниже
                    ["<C-f>"] = cmp.mapping.scroll_docs(4), -- Прокрутить документацию вверх
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4), -- Прокрутить документацию вниз
                }),
                -- nvim-cmp с 0.11 использует 'winborder' как рамку по умолчанию.
                -- Оставляем меню автодополнения в прежнем стиле без рамки.
                window = {
                    completion = { border = "none" },
                    documentation = { border = "none" },
                },
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "path" },
                }),
            })
        end,
    },
    {
        "L3MON4D3/LuaSnip",
        version = "v2.*",
        build = function()
            if vim.fn.executable("make") ~= 1 or vim.fn.executable("cc") ~= 1 then
                vim.notify_once(
                    "[andrey] make или cc не найдены: jsregexp не собран (LuaSnip работает без него)",
                    vim.log.levels.WARN
                )
                return
            end
            vim.fn.system({ "make", "install_jsregexp" })
            if vim.v.shell_error ~= 0 then
                vim.notify_once("[andrey] jsregexp не собрался: :Lazy build LuaSnip", vim.log.levels.WARN)
            end
        end,
    },
}
