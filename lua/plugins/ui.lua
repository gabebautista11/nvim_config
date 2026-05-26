return {
	{
		"nvim-mini/mini.animate",
		version = "*",
		event = "VeryLazy",
		config = function()
			require("mini.animate").setup()
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		event = "VeryLazy",
		opts = function()
			return {
				sections = {
					lualine_a = { "mode" },
					lualine_b = { "branch" },
					lualine_c = { {
						function()
							return vim.g.colors_name or "No Color Scheme"
						end,
					}, },
					lualine_x = { "filename" },
					lualine_y = { "filetype" },
					lualine_z = { "lsp_status" },
				},
			}
		end,
	},

	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("tokyonight-moon")
		end,
	},
	{
		'romgrk/barbar.nvim',
		dependencies = {
			'lewis6991/gitsigns.nvim', -- OPTIONAL: for git status
			'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
		},
		event = "VimEnter",
		init = function() vim.g.barbar_auto_setup = false end,
		opts = {
			-- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
			-- animation = true,
			-- insert_at_start = true,
			-- …etc.
			icons = {
				buffer_index = true,

			},
			sidebar_filetypes = {
				NvimTree = { event = "BufWipeout", text = "Nvim Tree" }
			},
		},
		keys = {
			{ "<leader>bc", "<cmd>BufferClose<CR>",    mode = "n", desc = "Close" },
			{ "<leader>b1", "<cmd>BufferGoto 1<CR>",   mode = "n", desc = "Go To 1" },
			{ "<leader>b2", "<cmd>BufferGoto 2<CR>",   mode = "n", desc = "Go To 2" },
			{ "<leader>b3", "<cmd>BufferGoto 3<CR>",   mode = "n", desc = "Go To 3" },
			{ "<leader>b4", "<cmd>BufferGoto 4<CR>",   mode = "n", desc = "Go To 4" },
			{ "<leader>b5", "<cmd>BufferGoto 5<CR>",   mode = "n", desc = "Go To 5" },
			{ "<leader>b6", "<cmd>BufferGoto 6<CR>",   mode = "n", desc = "Go To 6" },
			{ "<leader>b7", "<cmd>BufferGoto 7<CR>",   mode = "n", desc = "Go To 7" },
			{ "<leader>b8", "<cmd>BufferGoto 8<CR>",   mode = "n", desc = "Go To 8" },
			{ "<leader>b9", "<cmd>BufferGoto 9<CR>",   mode = "n", desc = "Go To 9" },
			{ "<leader>bl", "<cmd>BufferLast<CR>",     mode = "n", desc = "Last" },
			{ "<leader>bn", "<cmd>BufferNext<CR>",     mode = "n", desc = "Next" },
			{ "<leader>bp", "<cmd>BufferPrevious<CR>", mode = "n", desc = "Previous" }

		},
		version = '^1.0.0', -- optional: only update when a new 1.x version is released
	},
}
