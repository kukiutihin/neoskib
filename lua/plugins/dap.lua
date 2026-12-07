local is_zoomed = false
local saved_layout = nil

local function restore_zoom()
	if is_zoomed then
		if saved_layout then
			vim.cmd(saved_layout)
		else
			vim.cmd("wincmd =")
		end
		is_zoomed = false
		saved_layout = nil
	end
end

local function toggle_zoom()
	if is_zoomed then
		restore_zoom()
	else
		saved_layout = vim.fn.winrestcmd()
		vim.cmd("wincmd _ | wincmd |")
		is_zoomed = true
	end
end

local function open_float(element)
	local width = math.floor(vim.o.columns * 0.93)
	local height = math.floor(vim.o.lines * 0.87)

	require("dapui").float_element(element, {
		width = width,
		height = height,
		enter = true,
		position = "center",
	})
end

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
					open_float("console")
				end,
				desc = "Toggle DAP Console",
			},
			{
				"<leader>dt",
				function()
					open_float("repl")
				end,
				desc = "Toggle DAP REPL",
			},
			{
				"<leader>z",
				toggle_zoom,
				desc = "Toggle window fullscreen",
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

			vim.keymap.set("n", "<Esc>", function()
				restore_zoom()
				vim.cmd("nohlsearch")
			end, { desc = "Restore split layout or clear search highlight" })

			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"dap-repl",
					"dapui_scopes",
					"dapui_watches",
					"dapui_stacks",
					"dapui_breakpoints",
					"dapui_console",
				},
				callback = function(ev)
					vim.keymap.set("n", "<Esc>", restore_zoom, { buffer = ev.buf, nowait = true })
					if ev.match == "dap-repl" then
						vim.keymap.set("i", "<Esc>", function()
							vim.cmd("stopinsert")
							restore_zoom()
						end, { buffer = ev.buf, nowait = true })
					end
				end,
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
				restore_zoom()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				restore_zoom()
				dapui.close()
			end
		end,
	},
}
