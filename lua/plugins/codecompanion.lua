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
							"buffer",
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
						model = {
							default = "deepseek-flash",
							choices = {
								["deepseek-flash"] = { opts = { can_reason = false } },
								["deepseek-v4-pro"] = { opts = { can_reason = true } },
							},
						},
						max_tokens = {
							default = 16384,
						},
					},
				})
			end,
		},
	},
}
