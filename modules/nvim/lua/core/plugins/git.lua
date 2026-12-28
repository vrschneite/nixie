local gh = require('core.utils').gh

vim.pack.add {
  gh 'NeogitOrg/neogit',
  gh 'nvim-lua/plenary.nvim',
  gh 'sindrets/diffview.nvim',
  gh 'nvim-telescope/telescope.nvim',
}

require('neogit').setup {}

vim.keymap.set('n', '<leader>gg', '<cmd>Neogit<cr>', { desc = 'Show Neogit UI' })
