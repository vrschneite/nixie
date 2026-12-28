local gh = require("core.utils").gh

vim.pack.add({ gh("stevearc/conform.nvim") })
require("conform").setup({
	notify_on_error = false,
	format_on_save = function(bufnr)
		local enabled_filetypes = {
			lua = true,
			rust = true,
			javascript = true,
			javascriptreact = true,
			typescript = true,
			typescriptreact = true,
			nix = true,
		}
		if enabled_filetypes[vim.bo[bufnr].filetype] then
			return { timeout_ms = 300 }
		else
			return nil
		end
	end,
	default_format_opts = {
		lsp_format = "fallback",
	},
	formatters_by_ft = {
		rust = { "rustfmt" },
		javascript = { "biome", "prettier", stop_after_first = true },
		javascriptreact = { "biome", "prettier", stop_after_first = true },
		typescript = { "biome", "prettier", stop_after_first = true },
		typescriptreact = { "biome", "prettier", stop_after_first = true },
		json = { "biome" },
		jsonc = { "biome" },
		css = { "biome", "prettier" },
		scss = { "biome", "prettier" },
		html = { "biome", "prettier" },
		xml = { "xmllint" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		zsh = { "shfmt" },
		c = { "clang_format" },
		cpp = { "clang_format" },
		nix = { "nixfmt" },
	},
})

vim.keymap.set({ "n", "v" }, "<leader>f", function()
	require("conform").format({ async = true })
end, { desc = "[F]ormat buffer" })
