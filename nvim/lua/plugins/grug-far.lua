vim.pack.add {
  { src = 'https://github.com/MagicDuck/grug-far.nvim' },
}

local grug_far = require 'grug-far'

grug_far.setup {
  transient = true,
}

vim.keymap.set({ 'n', 'x' }, '<leader>sR', function() grug_far.open() end, { desc = 'Search and replace' })
