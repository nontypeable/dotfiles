-- Отступы и табы
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.shiftround = true

-- Внешний вид и навигация
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.pumheight = 5
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 7
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.termguicolors = true

-- Файлы и история
vim.opt.swapfile = false
local undo_dir = vim.fn.stdpath("state") .. "/undodir"
vim.fn.mkdir(undo_dir, "p")
vim.opt.undodir = undo_dir
vim.opt.undofile = true

-- Клипборд
-- Включаем системный клипборд только если Neovim нашёл провайдер,
-- иначе каждый yank пишет "clipboard: No provider".
if vim.fn.has("clipboard") == 1 then
    vim.opt.clipboard:append("unnamedplus")
end

-- Поиск и замена
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.inccommand = "split"

-- Сплиты
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Редактирование
vim.opt.completeopt = { "menuone", "noselect", "noinsert" }
vim.opt.updatetime = 250
vim.opt.timeoutlen = 400

-- Диагностика
vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { spacing = 2, source = "if_many" },
    update_in_insert = false,
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
        end,
    },
    float = { border = "rounded", source = true },
})

-- LSP
if vim.lsp.inlay_hint then
    vim.lsp.inlay_hint.enable(true)
end
