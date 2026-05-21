return {
	{
		'akinsho/toggleterm.nvim',
		version = '*',
		config = true,
		keys = {
			{ "<leader>c", "<cmd>ToggleTerm<cr>", desc = "Toggle Console " },
		},
		opts = {
			direction = "float",
			float_opts = {
				border = "curved",
			},

			on_open = function(term)
				vim.keymap.set("t", "<Esc>", function()
						term:close()
					end,
					{ buffer = term.bufnr, noremap = true, silent = true })
			end,

		},
	},
}
