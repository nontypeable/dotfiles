-- Отключаем netrw до загрузки плагинов (его заменяет neo-tree)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.g.mapleader = ","
vim.g.maplocalleader = ","

vim.loader.enable()

require("andrey.core.options")
require("andrey.core.keymaps")
require("andrey.core.autocmds")

-- Встроенная цветовая схема: приглушённая, минимальная палитра
pcall(vim.cmd.colorscheme, "habamax")

require("andrey.bootstrap")
