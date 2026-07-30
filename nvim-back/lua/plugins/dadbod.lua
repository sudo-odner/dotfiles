-- lua/plugins/dadbod.lua: For database (SQL and NOSQL) file complete like DataGrip
return {
	"kristijanhusak/vim-dadbod-ui",
	dependencies = {
		{ "tpope/vim-dadbod", lazy = true },
		-- TODO: Add autocomplete to files (.sql, .psql and other)
	},
	cmd = {
		"DBUI",
		"DBUIToggle",
		"DBUIAddConnection",
		"DBUIFindBuffer",
	},
	init = function()
		-- Иконки для интерфейса
		vim.g.db_ui_use_nerd_fonts = 1
		-- Отключаем автоматическое создание папок для сохранения запросов
		vim.g.db_ui_save_location = ""
	end,
	keys = {
		{ "<leader>Db", "<cmd>DBUIToggle<cr>", desc = "Toggle DB UI" },
		{ "<leader>Df", "<cmd>DBUIFindBuffer<cr>", desc = "Find Buffer in DB UI" },
	},
}
