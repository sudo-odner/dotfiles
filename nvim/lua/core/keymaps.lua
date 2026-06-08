vim.g.mapleader = " "

-- Перезагрузить текущий файл конфигурации
vim.keymap.set("n", "<leader>sv", "<cmd>source %<cr>", { desc = "Source current file" })

-- Сохранить файл
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

-- Нужные vim.keymap

-- Разделение окон (сплиты как в LazyVim)
vim.keymap.set("n", "<leader>-", "<C-w>s", { desc = "Разделить окно по горизонтали" })
vim.keymap.set("n", "<leader>|", "<C-w>v", { desc = "Разделить окно по вертикали" })

-- Быстрое перемещение между буферам
vim.keymap.set(
	"n",
	"<leader><tab>",
	"<cmd>b#<cr>",
	{ desc = "Переключить на предыдущий буфер" }
)

-- Выход из режима insert & поиска в буфере
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search hightlighting", silent = true })

-- Навигация по окнам (Ctrl + hjkl)
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "go to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "go to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "go to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "go to right window" })

-- Навигация по буферам (открытым файлам)
vim.keymap.set("n", "[b", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
vim.keymap.set("n", "]b", "<cmd>bnext<cr>", { desc = "Next Buffer" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })

-- Скролл экрана:
-- Центруем скролл по центру экрана
vim.keymap.set("n", "<C-d>", "<C-d>zz", { remap = false, desc = "<move up> in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { remap = false, desc = "<move down> in buffer with cursor centered" })

-- Работа с системным буфером обмена
-- Копирование
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Yank line to system clipboard" })

-- Вставка
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- Закрывать вспомогательные окна по нажатию 'q'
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
