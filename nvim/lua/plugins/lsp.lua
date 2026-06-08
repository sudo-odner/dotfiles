-- lua/plugins/lsp.lua: For install and steup LSP server (with plugins for better client Lua, blink(autocpmlete), breadcrums)
-- lua/plugins/lsp.lua: For install and setup LSP

-- Серверы которые нужно установить и использовать
local servers = {
	lua_ls = {
		settings = {
			Lua = {
				completion = { callSnippet = "Replace" },
				diagnostics = { disable = { "missing-fields" } },
			},
		},
	},
	gopls = {},
	rust_analyzer = {},
	pyright = {},
	dockerls = {},
	nginx_language_server = {},
	buf_ls = {
		cmd = { "buf", "lsp", "serve" },
		filetypes = { "proto" },
		root_dir = function(fname)
			local util = require("lspconfig.util")
			-- Сначала ищем buf.yaml как можно ближе к файлу (внутри shared/api/proto)
			return util.root_pattern("buf.yaml", "buf.gen.yaml")(fname)
				-- Если не нашли, откатываемся на корень репозитория
				or util.root_pattern(".git")(fname)
		end,
	},
}

-- Горячие клавиши, которые регистрируются при подключении LSP к файлу
local function on_attach(client, bufnr)
	local function map(keys, func, desc)
		vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
	end

	-- Навигация по коду
	map("gd", "<cmd>Telescope lsp_definitions<CR>", "Перейти к определению")
	map("gr", "<cmd>Telescope lsp_references<CR>", "Найти ссылки")
	map("gI", "<cmd>Telescope lsp_implementations<CR>", "Перейти к реализации")
	map("gD", vim.lsp.buf.declaration, "Перейти к объявлению")
	map("K", function()
		vim.lsp.buf.hover({ border = "rounded" })
	end, "Показать документацию")

	-- Действия с кодом
	map("<leader>cr", vim.lsp.buf.rename, "Переименовать переменную")
	map("<leader>ca", vim.lsp.buf.code_action, "Действия с кодом")

	-- Работа с диагностикой ошибок (совместимо с nvim 0.10/0.11/0.12+)
	map("<leader>cd", vim.diagnostic.open_float, "Показать ошибку в окне")
	map("[d", function()
		vim.diagnostic.jump({ count = -1, float = true })
	end, "Предыдущая ошибка")
	map("]d", function()
		vim.diagnostic.jump({ count = 1, float = true })
	end, "Следующая ошибка")

	-- Копирование ошибки в буфер обмена
	map("<leader>cy", function()
		local diagnostics = vim.diagnostic.get(0, { lnum = vim.api.nvim_win_get_cursor(0)[1] - 1 })
		if vim.tbl_isempty(diagnostics) then
			vim.notify("На этой строке нет ошибок", vim.log.levels.INFO)
			return
		end
		vim.fn.setreg("+", diagnostics[1].message)
		vim.notify("Текст ошибки скопирован в буфер обмена", vim.log.levels.INFO)
	end, "Скопировать ошибку")

	-- Хлебные крошки (Navic)
	if client and client:supports_method("textDocument/documentSymbol") then
		require("nvim-navic").attach(client, bufnr)
	end

	-- Подсказки типов (Inlay Hints) — строго для текущего файла
	if client and client:supports_method("textDocument/inlayHint") then
		map("<leader>ti", function()
			vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
		end, "Переключить подсказки типов")
		vim.lsp.inlay_hint.enable(false, { bufnr = bufnr }) -- По умолчанию выключены
	end
end

return {
	-- Настройка LSP клиентов
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			{ "williamboman/mason.nvim", config = true },
			"williamboman/mason-lspconfig.nvim",
			"blink.cmp",
		},
		config = function()
			local lspconfig = require("lspconfig")
			local mason_lspconfig = require("mason-lspconfig")
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- Настройка отображения ошибок
			vim.diagnostic.config({
				update_in_insert = false,
				virtual_text = { prefix = "●", spacing = 4 },
				underline = true,
				severity_sort = true,
				float = { border = "rounded" },
			})

			-- Регистрация горячих клавиш при подключении любого LSP
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
				callback = function(event)
					local client = vim.lsp.get_client_by_id(event.data.client_id)
					on_attach(client, event.buf)
				end,
			})

			-- Автоматическая установка и инициализация всех указанных серверов
			mason_lspconfig.setup({
				ensure_installed = vim.tbl_keys(servers),
				handlers = {
					function(server_name)
						local server_opts = servers[server_name] or {}
						-- Интегрируем автодополнение от blink.cmp
						server_opts.capabilities =
							vim.tbl_deep_extend("force", {}, capabilities, server_opts.capabilities or {})
						lspconfig[server_name].setup(server_opts)
					end,
				},
			})
		end,
	},
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		-- Fust autocomplete
		"saghen/blink.cmp",
		dependencies = { "rafamadriz/friendly-snippets" },
		version = "1.*",
		event = "InsertEnter",
		opts = {
			keymap = {
				preset = "default",
				["<C-n>"] = { "select_next", "fallback" },
				["<C-p>"] = { "select_prev", "fallback" },
				["<C-b>"] = { "scroll_documentation_up", "fallback" },
				["<C-f>"] = { "scroll_documentation_down", "fallback" },
				["<C-Space>"] = { "show", "fallback" },
				["<CR>"] = { "accept", "fallback" },
				["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			snippets = { preset = "default" },
			appearance = { nerd_font_variant = "mono" },
			signature = {
				enabled = true,
				window = { border = "rounded", direction_priority = { "s", "n" } },
			},
			completion = {
				keyword = { range = "full" },
				accept = { auto_brackets = { enabled = true } },
				menu = {
					border = "rounded",
					draw = {
						treesitter = { "lsp" },
						columns = { { "kind_icon", gap = 1 }, { "label", "label_description", gap = 1 } },
					},
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
					window = { border = "rounded" },
				},
				ghost_text = { enabled = true },
			},
		},
	},
	{
		-- Setting breadcrumbs
		"SmiteshP/nvim-navic",
		opts = {
			highlight = true,
			separator = " > ",
			depth_limit = 5,
		},
	},
}
