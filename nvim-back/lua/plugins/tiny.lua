-- lua/plugins/tiny.lua: For tine packages, with tine settings
return {
	{
		-- Terminal in nvim
		"akinsho/toggleterm.nvim",
		config = function()
			require("toggleterm").setup({
				open_mapping = "<C-\\>",
				terminal_mappings = true,
				direction = "float",
				float_opts = {
					border = "curved",
				},
			})
		end,
	},
	{
		-- Navigate keymaps
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<leader>b", group = "буферы", icon = "󰓩 " },
				{ "<leader>c", group = "код", icon = " " },
				{ "<leader>f", group = "файлы", icon = "󰈔 " },
				{ "<leader>g", group = "git", icon = "󰊢 " },
				{ "<leader>gc", group = "конфликты git", icon = " " },
				{ "<leader>gd", group = "diff git", icon = "󰊢 " },
				{ "<leader>gh", group = "hunks git", icon = "󰊢 " },
				{ "<leader>s", group = "поиск", icon = " " },
				{ "<leader>t", group = "переключатели", icon = " " },
				{ "g", group = "переход" },
				{ "[", group = "предыдущий" },
				{ "]", group = "следующий" },
			},
		},
	},
	{
		-- I don't know, for practis nvim style?
		"ThePrimeagen/vim-be-good",
	},
}
