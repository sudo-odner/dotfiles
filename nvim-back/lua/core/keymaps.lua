vim.g.mapleader = " "

-- Сохранить текущий файл
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Сохранить файл" })

-- Перезагрузить текущую конфигурацию
vim.keymap.set("n", "<leader>sv", "<cmd>source %<cr>", { desc = "Перезагрузить текущий файл" })

-- Выход из режима вставки
vim.keymap.set("i", "<C-c>", "<Esc>")
-- Очистка подсветки поиска
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Очистить подсветку поиска", silent = true })

-- Скролл экрана с центрированием курсора
vim.keymap.set("n", "<C-d>", "<C-d>zz", { remap = false, desc = "Скролл вниз (центрировать)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { remap = false, desc = "Скролл вверх (центрировать)" })

-- Переход между окнами (Ctrl + hjkl)
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Перейти к левому окну" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Перейти к нижнему окну" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Перейти к верхнему окну" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Перейти к правому окну" })

-- Разделение окон
vim.keymap.set("n", "<leader>-", "<C-w>s", { desc = "Разделить окно горизонтально" })
vim.keymap.set("n", "<leader>|", "<C-w>v", { desc = "Разделить окно вертикально" })
-- Быстрое переключение на предыдущий активный буфер
vim.keymap.set("n", "<leader><tab>", "<cmd>b#<cr>", { desc = "Предыдущий активный буфер" })

-- Переключение между буферами (Shift + H/L или [b / ]b)
vim.keymap.set("n", "[b", "<cmd>bprevious<cr>", { desc = "Предыдущий буфер" })
vim.keymap.set("n", "]b", "<cmd>bnext<cr>", { desc = "Следующий буфер" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Предыдущий буфер" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Следующий буфер" })

-- Закрытие буферов
vim.keymap.set("n", "<leader>bd", "<cmd>bd<cr>", { desc = "Закрыть текущий буфер" })

-- Копирование в системный буфер
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Копировать в буфер обмена" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Копировать строку в буфер обмена" })

-- Вставка из системного буфера
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Вставить из буфера обмена" })
vim.keymap.set(
	{ "n", "v" },
	"<leader>P",
	'"+P',
	{ desc = "Вставить перед из буфера обмена" }
)

vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"qf",
		"help",
		"man",
		"notify",
		"lspinfo",
		"spectre_panel",
		"startuptime",
		"tsplayground",
		"PlenaryTestPopup",
	},
	callback = function(event)
		vim.bo[event.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
	end,
})
