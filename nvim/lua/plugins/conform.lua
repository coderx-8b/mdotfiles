require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run multiple formatters sequentially
		python = { "isort", "black" },
		-- You can customize some of the format options for the filetype (:help conform.format)
		rust = { "rustfmt", lsp_format = "fallback" },
		-- Conform will run the first available formatter
		javascript = { "prettierd", "prettier", stop_after_first = true },
		c = { "clang-format", lsp_format = "fallback" },
        cpp = {"clang-format", lsp_format = "fallback"},
        go = {"gofmt", lsp_format = "fallback"},
	},
})


vim.keymap.set("n", "<C-f>", require("conform").format, {})
-- vim.api.nvim_create_autocmd("BufWritePre", {
--   pattern = "*",
--   callback = function(args)
--     require("conform").format({ bufnr = args.buf })
--   end,
-- })
