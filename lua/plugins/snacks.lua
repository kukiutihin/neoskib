return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		picker = {
			enabled = true,
			layout = {
				preset = "ivy",
				layout = {
					height = 0.7, -- 70% of screen height (default for ivy is 0.4)
					width = 0, -- full width
				},
			},
			sources = {
				select = {
					layout = {
						preset = "select",
						layout = {
							height = 10,
							min_height = 5,
						},
					},
				},
			},

			win = {
				input = {
					keys = {
						["<Tab>"] = { "list_down", mode = { "i", "n" } },
						["<S-Tab>"] = { "list_up", mode = { "i", "n" } },

						["<C-s>"] = { "select_and_next", mode = { "i", "n" } },
					},
				},
			},
		},
		notifier = { enabled = false },
	},
	config = function(_, opts)
		local orig_win_set_config = vim.api.nvim_win_set_config
		vim.api.nvim_win_set_config = function(win, config)
			if type(config.height) == "number" then
				config.height = math.floor(config.height)
			end
			if type(config.width) == "number" then
				config.width = math.floor(config.width)
			end
			return orig_win_set_config(win, config)
		end

		require("snacks").setup(opts)
	end,
	keys = {
		{
			"<leader>ff",
			function()
				Snacks.picker.files()
			end,
			desc = "Find Files",
		},
		{
			"<leader>fg",
			function()
				Snacks.picker.grep()
			end,
			desc = "Grep",
		},
		{
			"<leader>fb",
			function()
				Snacks.picker.buffers()
			end,
			desc = "Buffers",
		},
		{
			"<leader>fr",
			function()
				Snacks.picker.recent()
			end,
			desc = "Recent",
		},

		{
			"<leader>gc",
			function()
				Snacks.picker.git_commits()
			end,
			desc = "Git Commits",
		},
		{
			"<leader>gs",
			function()
				Snacks.picker.git_status()
			end,
			desc = "Git Status",
		},

		{
			"<leader>fc",
			function()
				Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			desc = "Neovim config",
		},
	},
}
