-- lua/plugins/formatter.lua For install and configuration formatter
-- lua/plugins/formatter.lua: Настройка автоформатирования кода (Conform) и загрузки утилит

-- Список утилит форматирования для автоматической установки через Mason
local ensure_installed = {
	"stylua", -- Lua
	"gofumpt", -- Go (строгий форматтер)
	"goimports", -- Go (сортировка импортов)
	"black", -- Python (форматтер)
	"isort", -- Python (сортировка импортов)
	"prettier", -- JS/TS/HTML/CSS/JSON/Markdown/YAML
	"shfmt", -- Shell (bash/zsh)
	"buf", -- Protocol Buffers
}

-- 2. Картирование: какой форматтер запускать для какого типа файла
local formatters_by_ft = {
	lua = { "stylua" },
	go = { "goimports", "gofumpt" },
	python = { "isort", "black" },
	proto = { "buf" },

	javascript = { "prettier" },
	typescript = { "prettier" },
	javascriptreact = { "prettier" },
	typescriptreact = { "prettier" },
	json = { "prettier" },
	yaml = { "prettier" },
	markdown = { "prettier" },
	html = { "prettier" },
	css = { "prettier" },

	sh = { "shfmt" },
	bash = { "shfmt" },
	zsh = { "shfmt" },
}

return {
	{
		-- Установщик внешних утилит (форматтеров/линтеров)
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		opts = {
			ensure_installed = ensure_installed,
			auto_update = true,
		},
		config = function(_, opts)
			require("mason-tool-installer").setup(opts)
		end,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format({ async = true, lsp_fallback = true })
				end,
				mode = { "n", "v" },
				desc = "Форматировать код",
			},
			{
				"<leader>tf",
				"<cmd>FormatToggle<cr>",
				desc = "Переключить автоформат при сохранении",
			},
		},
		opts = {
			formatters_by_ft = formatters_by_ft,
			format_on_save = function(bufnr)
				-- Поддержка включения/выключения автоформата на ходу
				if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
					return
				end
				return {
					timeout_ms = 1500,
					lsp_fallback = true,
				}
			end,
		},
		config = function(_, opts)
			require("conform").setup(opts)

			-- Команда :FormatToggle для быстрого вкл/выкл автоформата при сохранении
			vim.api.nvim_create_user_command("FormatToggle", function(args)
				local is_global = not args.bang
				if is_global then
					vim.g.disable_autoformat = not vim.g.disable_autoformat
					local status = vim.g.disable_autoformat and "выключен" or "включен"
					vim.notify("Автоформат глобально " .. status, vim.log.levels.INFO)
				else
					vim.b.disable_autoformat = not vim.b.disable_autoformat
					local status = vim.b.disable_autoformat and "выключен" or "включен"
					vim.notify("Автоформат для этого файла " .. status, vim.log.levels.INFO)
				end
			end, {
				desc = "Переключить автоформат при сохранении (добавьте !, чтобы применить только к текущему файлу)",
				bang = true,
			})
		end,
	},
}
