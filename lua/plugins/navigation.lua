return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = 'make' },
		},
		keys = {
			{
				"<leader>tf",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>tg",
				function()
					require("telescope.builtin").live_grep()
				end,
				desc = "Live Grep",
			},


		},

	},
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		event = "VeryLazy",
		init = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
			vim.opt.termguicolors = true
		end,
		config = function()
			require("nvim-tree").setup({
				view = {
					width = {},
				}
			})
		end,

		keys = {
			{
				"<leader>e", "<cmd>NvimTreeFocus<cr>", desc = "Focus File Tree"
			},

		},
	},

	{
		'leo-alvarenga/homecoming.nvim',
		branch = 'nightly', -- Optional: specify the nightly branch if you want to use the latest features
		dependencies = {
			"nvim-tree/nvim-tree.lua",
			"nvim-telescope/telescope.nvim",
		},
		opts = {
			header = { "Welcome" },
			header_centered = true,
			sections = {
				{
					title = "Actions",
					items = {
						{
							label = "Explore",
							action = function()
								require("nvim-tree.api").tree.open()
							end,
						},
						{
							label = "New Buffer",
							action = function()
								vim.cmd.enew()
							end,
						},
						{
							label = "Telescope Files",
							action = function()
								require("telescope.builtin").find_files()
							end,
						},
						{
							label = "Telescope Live Grep",
							action = function()
								require("telescope.builtin").live_grep()
							end,
						},

					},
				},
				{
					title = "Configuration",
					items = {
						{
							label = "Neovim Configuration",
							action = function()
								require("nvim-tree.api").tree.toggle({
									path = vim.fn.stdpath("config"),
								})
							end,
						},
					}
				},

			},

		},
	},



}
