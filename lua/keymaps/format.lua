local k = vim.keymap.set

k({ "n", "v" }, "<leader>fs", function()
	vim.lsp.buf.format({ async = false })
	vim.cmd("write")
end, { desc = "Format and save buffer" })
