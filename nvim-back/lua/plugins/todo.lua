-- lua/plugins/todo.lua: Подсветка и поиск TODO комментариев по всему проекту
return {
	"folke/todo-comments.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	event = { "BufReadPost", "BufNewFile" },
	cmd = { "TodoTelescope", "TodoQuickFix" },
	opts = {},
	keys = {
		{
			"]t",
			function()
				require("todo-comments").jump_next()
			end,
			desc = "Следующий TODO",
		},
		{
			"[t",
			function()
				require("todo-comments").jump_prev()
			end,
			desc = "Предыдущий TODO",
		},
		{
			"<leader>st",
			"<cmd>TodoTelescope<cr>",
			desc = "Поиск TODO",
		},
		{
			"<leader>sT",
			"<cmd>TodoTelescope keywords=TODO,FIXME,BUG<cr>",
			desc = "Поиск TODO/FIXME/BUG",
		},
	},
}
