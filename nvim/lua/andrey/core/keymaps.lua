-- Поиск
vim.keymap.set("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Убрать подсветку поиска" })

-- Буферы
vim.keymap.set("n", "<leader>bb", "<C-^>", { desc = "Переключиться на альтернативный буфер" })

-- Путь
vim.keymap.set({ "n", "i" }, "<leader>cp", function()
    local rel_path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
    vim.fn.setreg("+", rel_path)
    vim.notify("Скопировано: " .. rel_path, vim.log.levels.INFO)
end, { desc = "Скопировать путь файла" })

-- Режим вставки
vim.keymap.set("i", "jk", "<Esc>", { desc = "Выйти из режима вставки" })

-- Вкладки
vim.keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Открыть новую вкладку" })
vim.keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Закрыть текущую вкладку" })
vim.keymap.set("n", "H", "gT", { desc = "Перейти на предыдущую вкладку" })
vim.keymap.set("n", "L", "gt", { desc = "Перейти на следующую вкладку" })

-- Сплиты
vim.keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Открыть вертикальный сплит" })
vim.keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Открыть горизонтальный сплит" })
vim.keymap.set("n", "<leader>sx", "<C-w>c", { desc = "Закрыть сплит" })
vim.keymap.set("n", "<leader>so", "<C-w>o", { desc = "Оставить только этот сплит" })
vim.keymap.set("n", "<leader>s=", "<C-w>=", { desc = "Выровнять сплиты" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Перейти в сплит слева" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Перейти в сплит снизу" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Перейти в сплит сверху" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Перейти в сплит справа" })

-- Визуальный режим
vim.keymap.set("v", "K", "<cmd>m '<-2<CR>gv=gv", { desc = "Переместить строку вверх" })
vim.keymap.set("v", "J", "<cmd>m '>+1<CR>gv=gv", { desc = "Переместить строку вниз" })
vim.keymap.set("v", "<", "<gv", { desc = "Сдвинуть влево" })
vim.keymap.set("v", ">", ">gv", { desc = "Сдвинуть вправо" })
