vim.pack.add {
  { src = 'https://github.com/folke/which-key.nvim' },
}

local which_key = require 'which-key'

which_key.setup {
  preset = 'helix',
  icons = { mappings = false, rules = false },
}

which_key.add {
  { '<leader>c', group = 'Code' },
  { '<leader>g', group = 'Git' },
  { '<leader>s', group = 'Search' },
  { 'gr', group = 'LSP' },
}
