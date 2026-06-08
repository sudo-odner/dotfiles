return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	opts = {
		-- Список языков, подсветки которых ядро должно автоматически установить
		-- Встроенные языки в ядро nvim, для которых устроновка не нужeн
		-- ("lua", "vim", "vimdoc", "markdown", "c")
		ensure_installed = {
			"bash",
			"go",
			"rust",
			"python",
			"javascript",
			"nginx",
		},
	},
}

-- К сожелению установщик пакетов LazyVim под капотом использует nvim-treesitter, без него
-- постоянно автоматическая ошибка. Когда будет желаение и время перейти на встроенный vim.pack()
-- лучше заюзать этот плагин от Lewis
-- return {
-- 	-- Используем новый официальный микро-компилятор для нативного ядра Neovim 0.12
-- 	"lewis6991/ts-install.nvim",
-- 	lazy = false,
-- 	opts = {
-- 		-- Список языков, подсветки которых ядро должно автоматически установить
-- 		-- Встроенные языки в ядро nvim, для которых устроновка не нужн ("lua", "vim", "vimdoc", "markdown", "c")
-- 		parsers = {
-- 			"bash",
-- 			"go",
-- 			"rust",
-- 			"python",
-- 			"javascript",
-- 			"nginx",
-- 		},
-- 	},
--
-- 	init = function()
-- 		-- Включаем встроенную нативную подсветку Neovim 0.12 динамически
-- 		vim.api.nvim_create_autocmd("FileType", {
-- 			callback = function(event)
-- 				local bufnr = event.buf
-- 				-- Получаем имя парсера для текущего типа файла (например, для help -> vimdoc, для sh -> bash)
-- 				-- nvim сам определят нужный форамат со скаченой подсветкой
-- 				local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype)
--
-- 				if lang then
-- 					-- Проверяем, установлен ли парсер в системе
-- 					local has_parser = pcall(vim.treesitter.language.inspect, lang)
-- 					if has_parser then
-- 						vim.treesitter.start(bufnr, lang)
-- 					end
-- 				end
-- 			end,
-- 		})
-- 	end,
-- }
