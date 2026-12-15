local k = vim.keymap.set

k({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", { desc = "Toggle Chat" })
k({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionActions<cr>", { desc = "Actions" })
k("v", "<leader>ai", ":'<,'>CodeCompanion ", { desc = "Inline Prompt" })
k("v", "ga", "<cmd>CodeCompanionChat Add<cr>", { desc = "Add Selection to Chat" })

k("v", "<leader>as", function()
	local start_line = vim.fn.line("v")
	local end_line = vim.fn.line(".")
	if start_line > end_line then
		start_line, end_line = end_line, start_line
	end

	local esc = vim.api.nvim_replace_termcodes("<Esc>", true, false, true)
	vim.api.nvim_feedkeys(esc, "nx", false)

	vim.cmd(string.format("%d,%dCodeCompanionChat Add", start_line, end_line))

	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)
		if vim.bo[buf].filetype == "codecompanion" then
			vim.api.nvim_set_current_win(win)
			vim.cmd("normal! G$")
			vim.cmd("startinsert!")
			break
		end
	end
end, { desc = "Send Selection to Chat & Focus" })
