return {
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap",
			"nvim-neotest/nvim-nio",
		},
		keys = {
			{
				"<leader>dc",
				function()
					require("dapui").float_element("console", {
						width = 170,
						height = 37,
						enter = true,
						position = "center",
					})
				end,
				desc = "Toggle DAP Console",
			},
			{
				"<leader>dr",
				function()
					require("dapui").float_element("repl", {
						width = 170,
						height = 37,
						enter = true,
						position = "center",
					})
				end,
				desc = "Toggle DAP REPL",
			},
		},
		config = function()
			local dap = require("dap")
			require("dap.ext.vscode").type_to_filetypes["lldb"] = { "c", "cpp" }
			local dapui = require("dapui")

			local function set_dapui_highlights()
				vim.api.nvim_set_hl(0, "DapUIFloatBorder", { link = "FloatBorder" })
				vim.api.nvim_set_hl(0, "DapUIFloatNormal", { link = "NormalFloat" })
			end
			set_dapui_highlights()
			vim.api.nvim_create_autocmd("ColorScheme", {
				callback = set_dapui_highlights,
			})

			dapui.setup({
				controls = {
					enabled = false,
				},
				floating = {
					border = "rounded",
				},
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 1.0 },
						},
						position = "right",
						size = 0.48,
					},
				},
			})

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end
		end,
	},
}
