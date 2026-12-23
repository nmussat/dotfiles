return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local conform = require("conform")
		-- prettier on large Markdown takes over 1s under load
		local format_opts = { lsp_format = "fallback", timeout_ms = 5000 }

		conform.setup({
			formatters_by_ft = {
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				json = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				lua = { "stylua" },
				python = { "ruff" },
			},
			format_on_save = format_opts,
		})

		vim.keymap.set({ "n", "v" }, "<leader>f", function()
			conform.format(format_opts)
		end, { desc = "Format file or range (in visual mode)" })
	end,
}
