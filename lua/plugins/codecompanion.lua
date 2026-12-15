return {
	"olimorris/codecompanion.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	opts = {
		display = {
			chat = {
				window = {
					layout = "vertical",
					position = "right",
					width = 0.45,
				},
			},
		},
		strategies = {
			chat = {
				adapter = "deepseek",
				tools = {
					opts = {
						default_tools = {
							"files",
						},
						auto_submit_errors = true,
						auto_submit_success = true,
					},
				},
			},
			inline = { adapter = "deepseek" },
		},
		adapters = {
			deepseek = function()
				return require("codecompanion.adapters").extend("deepseek", {
					env = {
						api_key = function()
							return os.getenv("DEEPSEEK_API_KEY")
						end,
					},
					schema = {
						model = { default = "deepseek-flash" },
					},
				})
			end,
		},
	},
}
