return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			ensure_installed = {
				"lua",
				"html",
				"css",
				"javascript",
				"rust",
				"c",
				"cpp",
				"python",
				"latex",
				"markdown",
				"markdown_inline",
				"comment",
				"typst",
				"yaml",
			},
			highlight = { enable = true },
			indent = { enable = true },
		},
		config = function(_, opts)
			require("nvim-treesitter.config").setup(opts)
		end,
	},
}
