local gh = require("core.utils").gh

vim.pack.add({ gh("Shatur/neovim-ayu") })
---@diagnostic disable-next-line: missing-fields
require("ayu").setup({
	mirage = false,
	terminal = true,
	overrides = {},
})

vim.cmd.colorscheme("ayu")
