local gh = require('core.utils').gh

vim.pack.add {
  gh 'pablopunk/todo.nvim',
}

require('todo').setup { map = '<leader>tt' }
