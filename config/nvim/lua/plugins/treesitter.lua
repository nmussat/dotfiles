return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		local treesitter = require("nvim-treesitter")

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "gotmpl" },
			callback = function()
				vim.treesitter.start()
			end,
		})

		treesitter.install({
			"bash",
			"c",
			"css",
			"dockerfile",
			"gitignore",
			"go",
			"gotmpl",
			"html",
			"javascript",
			"json",
			"lua",
			"markdown",
			"markdown_inline",
			"python",
			"tsx",
			"typescript",
			"vim",
			"yaml",
		})

		-- treesitter.setup({
		-- 	highlight = {
		-- 		enable = true,
		-- 		additional_vim_regex_highlighting = false,
		-- 	},
		-- 	indent = { enable = true },
		-- 	autotag = {
		-- 		enable = true,
		-- 	},
		-- 	ensure_installed = {
		-- 		"bash",
		-- 		"c",
		-- 		"css",
		-- 		"dockerfile",
		-- 		"gitignore",
		-- 		"go",
		-- 		"gotmpl",
		-- 		"html",
		-- 		"javascript",
		-- 		"json",
		-- 		"lua",
		-- 		"markdown",
		-- 		"markdown_inline",
		-- 		"python",
		-- 		"tsx",
		-- 		"typescript",
		-- 		"vim",
		-- 		"yaml",
		-- 	},
		-- 	incremental_selection = {
		-- 		enable = true,
		-- 		keymaps = {
		-- 			init_selection = "<C-space>",
		-- 			node_incremental = "<C-space>",
		-- 			scope_incremental = false,
		-- 			node_decremental = "<bs>",
		-- 		},
		-- 	},
		-- 	rainbow = {
		-- 		enable = true,
		-- 		disable = { "html" },
		-- 		extended_mode = false,
		-- 		max_file_lines = nil,
		-- 	},
		-- 	context_commentstring = {
		-- 		enable = true,
		-- 		enable_autocmd = false,
		-- 	},
		-- })
	end,
	-- dependencies = {
	-- 	"windwp/nvim-ts-autotag",
	-- },
	-- event = { "BufReadPre", "BufNewFile" },
}
