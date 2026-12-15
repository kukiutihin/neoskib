return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = { "rafamadriz/friendly-snippets" },
	config = function()
		require("blink.cmp").setup({
			keymap = {
				preset = "default",
				["<CR>"] = { "accept", "fallback" },
				["<Tab>"] = { "select_next", "fallback" },
				["<S-Tab>"] = { "select_prev", "fallback" },
			},
			completion = {
				menu = {
					border = "rounded",
					winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection,Search:None",
				},

				documentation = {
					auto_show = true,
					treesitter_highlighting = true,
					auto_show_delay_ms = 200,

					window = {
						border = "rounded",
						winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,EndOfBuffer:None",
					},
				},
			},
			appearance = {
				use_nvim_cmp_as_default = true,
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
				per_filetype = {
					sql = { "snippets", "dadbod", "buffer" },
					mysql = { "snippets", "dadbod", "buffer" },
					plsql = { "snippets", "dadbod", "buffer" },
				},
				providers = {
					dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
				},
			},
		})

		-- Make documentation window border visible
		vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = "#5f5f5f", bg = "NONE" })
	end,
}
