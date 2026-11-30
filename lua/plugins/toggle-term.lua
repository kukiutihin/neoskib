return {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
        open_mapping = [[<c-`>]],
        direction = 'horizontal',
        size = 25,
    },
    config = function(_, opts)
        require("toggleterm").setup(opts)

        vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

        vim.api.nvim_create_autocmd("TermOpen", {
            pattern = "term://*toggleterm#*",
            callback = function(event)
                vim.keymap.set("n", "q", "<cmd>ToggleTerm<cr>", {
                    buffer = event.buf,
                    silent = true,
                    desc = "Close toggleterm",
                })
            end,
        })
    end,
}
