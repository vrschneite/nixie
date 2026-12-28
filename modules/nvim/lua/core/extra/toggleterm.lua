local gh = require('core.utils').gh

vim.pack.add {
  gh 'akinsho/toggleterm.nvim',
}
require('toggleterm').setup {
  size = 10,
  open_mapping = [[<F9>]],
  direction = 'float',
  close_on_exit = true,
  start_in_insert = true,
}
