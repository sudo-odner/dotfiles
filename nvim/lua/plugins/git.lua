return {
	-- 1. Gitsigns: Отображение изменений слева и быстрый просмотр hunks
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "▎" },
				change = { text = "▎" },
				delete = { text = "" },
				topdelete = { text = "" },
				changedelete = { text = "▎" },
			},
			current_line_blame = true, -- Показывать автора коммита в конце строки
			current_line_blame_opts = {
				virt_text = true,
				virt_text_pos = "eol",
				delay = 500,
			},
			current_line_blame_formatter = "   <author> • <author_time:%Y-%m-%d>",
			preview_config = { border = "rounded" },
			on_attach = function(bufnr)
				local gs = require("gitsigns")

				local function map(mode, l, r, desc)
					vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
				end

				-- Навигация по изменениям (Hunks)
				map("n", "]h", function()
					gs.nav_hunk("next")
				end, "Следующее изменение")
				map("n", "[h", function()
					gs.nav_hunk("prev")
				end, "Предыдущее изменение")

				map("n", "<leader>ghp", gs.preview_hunk, "Preview Hunk")
				map("n", "<leader>ghi", gs.preview_hunk_inline, "Inline Diff")
				map("n", "<leader>ghr", gs.reset_hunk, "Reset Hunk")
				map("n", "<leader>ghs", gs.stage_hunk, "Stage Hunk")
				map("n", "<leader>ghp", gs.preview_hunk, "Просмотреть изменение (Popup)")

				-- Показывает изменения текущего блока во всплывающем окошке

				-- Сплит «было/стало» для текущего файла (Пункт 4)
				map("n", "<leader>ghd", gs.diffthis, "Сравнить файл (Side-by-side)")
			end,
		},
	},

	-- 2. Git Conflict: Удобное разрешение конфликтов слияния (Пункт 2)
	{
		"akinsho/git-conflict.nvim",
		version = "*",
		config = function()
			require("git-conflict").setup({
				default_mappings = false,
				list_opener = "copen",
				disable_diagnostics = false,
				debug = false,
				highlights = {
					incoming = "DiffAdd",
					current = "DiffText",
				},
			})

			local map = vim.keymap.set
			-- Навигация по конфликтам
			map("n", "]x", "<cmd>GitConflictNextConflict<cr>", { desc = "Следующий конфликт" })
			map("n", "[x", "<cmd>GitConflictPrevConflict<cr>", { desc = "Предыдущий конфликт" })

			-- Выбор версии кода
			map(
				"n",
				"<leader>gco",
				"<cmd>GitConflictChooseOurs<cr>",
				{ desc = "Выбрать НАШ вариант (Ours)" }
			)
			map(
				"n",
				"<leader>gct",
				"<cmd>GitConflictChooseTheirs<cr>",
				{ desc = "Выбрать ИХ вариант (Theirs)" }
			)
			map(
				"n",
				"<leader>gcb",
				"<cmd>GitConflictChooseBoth<cr>",
				{ desc = "Оставить ОБА варианта (Both)" }
			)
			map(
				"n",
				"<leader>gc0",
				"<cmd>GitConflictChooseNone<cr>",
				{ desc = "Удалить оба варианта (None)" }
			)
		end,
	},

	-- 3. Diffview: Удобное сравнение коммитов и изменений по всему проекту (Пункт 5)
	{
		"sindrets/diffview.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
		keys = {
			-- Открыть/закрыть сравнение всех измененных файлов проекта
			{
				"<leader>gdo",
				"<cmd>DiffviewOpen<cr>",
				desc = "Открыть сравнение файлов проекта",
			},
			{ "<leader>gdc", "<cmd>DiffviewClose<cr>", desc = "Закрыть сравнение файлов" },
			-- Посмотреть историю изменений текущего файла
			{ "<leader>gdh", "<cmd>DiffviewFileHistory %<cr>", desc = "История текущего файла" },
		},
		config = function()
			require("diffview").setup({
				enhanced_diff_hl = true,
			})
		end,
	},
}
