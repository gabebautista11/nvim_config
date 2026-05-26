return {
	-- LSP management
	{
		"mason-org/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"lua_ls",
			},
			automatic_installation = true,

		},
		dependencies = {
			{
				"mason-org/mason.nvim",
				opts = {
					registries = {
						"github:mason-org/mason-registry",
						"github:Crashdummyy/mason-registry",
					},
				}
			},

			{
				"neovim/nvim-lspconfig",
				config = function()
					vim.lsp.config("csharp_ls", {
						init_options = {
							['csharp.razorSupport'] = true,
						},

						filetypes = { "cs", "razor" },
					})

					vim.lsp.config("html", {
						filetypes = { "html", "razor" },

					})
				end,
				keys = {
					{
						"<leader>lr", vim.lsp.buf.rename, desc = "Rename Symbol",
					},
					{
						"<leader>la", vim.lsp.buf.code_action, desc = "Code Action",
					},
					{
						"<leader>lgd", vim.lsp.buf.defenition, desc = "Goto Defenition",
					},
					{
						"<leader>lgr", vim.lsp.buf.references, desc = "Goto Reference",
					},
					{
						"<leader>ld", vim.lsp.buf.hover, desc = "Hover Docs",
					}
				},
			},

		},
		event = "BufReadPre",
	},

	--Formatting Mangement
	{
		'stevearc/conform.nvim',
		event = "BufReadPre",
		opts = {
			format_on_save = {
				timeout_ms = 500,
				lsp_format = "fallback",

			},
		},

	},

	--treesitter

	-- {
	-- 	"romus204/tree-sitter-manager.nvim",
	-- 	dependencies = {}, -- tree-sitter CLI must be installed system-wide
	-- 	config = function()
	-- 		require("tree-sitter-manager").setup({
	-- 			-- Default Options
	-- 			ensure_installed = { "lua" }, -- list of parsers to install at the start of a neovim session
	-- 		})
	-- 	end,
	-- },

	-- language additions
	-- {
	-- 	"seblyng/roslyn.nvim",
	-- ---@module 'roslyn.config'
	-- 	---@type RoslynNvimConfig
	-- 		opts = {
	-- 			filewatching = "off",
	-- 		},
	-- }
	--


}
