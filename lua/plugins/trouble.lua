return {
	"folke/trouble.nvim",
	opts = {
		win = {
			size = 15,
		},
	},
	cmd = "Trouble",
	keys = {
		{
			"<leader>e",
			"<cmd>Trouble diagnostics toggle<cr>",
			desc = "Diagnostics (Trouble)",
		},
	},
}
