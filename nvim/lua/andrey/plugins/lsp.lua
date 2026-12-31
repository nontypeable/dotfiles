local servers = require("andrey.servers")

return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Настройки по умолчанию для всех включённых серверов.
            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        workspace = {
                            library = { vim.env.VIMRUNTIME },
                            checkThirdParty = false,
                        },
                        diagnostics = {
                            globals = { "vim" },
                        },
                        telemetry = { enable = false },
                    },
                },
            })

            -- Буферные мапы через LspAttach вместо on_attach: некоторые конфиги
            -- серверов (например, clangd) задают свой on_attach и иначе
            -- перекрыли бы наш.
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("andrey_lsp", { clear = true }),
                callback = function(ev)
                    if vim.b[ev.buf].andrey_lsp_mapped then
                        return
                    end
                    vim.b[ev.buf].andrey_lsp_mapped = true

                    local opts = { buffer = ev.buf, silent = true }

                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
                    vim.keymap.set("n", "<leader>cf", function()
                        vim.lsp.buf.format({ async = true })
                    end, opts)
                    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
                    vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts)
                end,
            })

            vim.lsp.enable(servers)
        end,
    },
}
