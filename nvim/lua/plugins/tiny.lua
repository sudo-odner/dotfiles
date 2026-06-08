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
				{ "<leader>c", group = "code", icon = " " },
				{ "<leader>g", group = "git", icon = "󰊢 " },
				{ "<leader>f", group = "find", icon = " " },
				{ "<leader>t", group = "toggle", icon = " " },
				{ "<leader>h", group = "hunks", icon = "󰊢 " },
			},
		},
	},
	{
		-- I don't know, for practis nvim style?
		"ThePrimeagen/vim-be-good",
	},
}
