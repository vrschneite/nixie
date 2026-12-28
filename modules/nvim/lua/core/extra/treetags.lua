local gh = require("core.utils").gh
vim.pack.add({
	{ src = gh("kkharji/sqlite.lua") },
	{
		src = gh("nvim-treesitter/nvim-treesitter"),
		version = "main",
	},
	{ src = gh("ibhagwan/fzf-lua") },
	{ src = gh("leblocks/treetags.nvim") },
})

local pickers = require("treetags").get_pickers("telescope")

vim.keymap.set("n", "<leader>ta", pickers.treetags_all, { desc = "Treetags: all definitions" })
vim.keymap.set("n", "<leader>tu", pickers.treetags_cword, { desc = "Treetags: word under cursor" })
vim.keymap.set("n", "<leader>tW", pickers.treetags_cWORD, { desc = "Treetags: WORD under cursor" })
vim.keymap.set("n", "<leader>tl", pickers.treetags_live, { desc = "Treetags: live search" })
vim.keymap.set("n", "<leader>tfa", pickers.treetags_files_all, { desc = "Treetags: all files" })
vim.keymap.set("n", "<leader>tfl", pickers.treetags_files_live, { desc = "Treetags: live files" })
