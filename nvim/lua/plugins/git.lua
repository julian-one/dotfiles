vim.pack.add {
  { src = 'https://github.com/lewis6991/gitsigns.nvim' },
  { src = 'https://github.com/tpope/vim-fugitive' },
}

require('gitsigns').setup {
  signs = {
    add = { text = '▎' },
    change = { text = '┆' },
    delete = { text = '▁' },
    topdelete = { text = '▔' },
    changedelete = { text = '┆' },
  },
  signs_staged_enable = false,
  current_line_blame = true,
  current_line_blame_formatter = '<author>, <author_time:%R>',
}

vim.keymap.set('n', '<leader>gm', function()
  local res = vim.system({ 'git', 'symbolic-ref', '--short', 'refs/remotes/origin/HEAD' }, { text = true }):wait()
  local base = res.code == 0 and vim.trim(res.stdout):gsub('^origin/', '') or nil
  if not base or base == '' then
    base = vim.system({ 'git', 'rev-parse', '--verify', '--quiet', 'main' }):wait().code == 0 and 'main' or 'master'
  end
  require('gitsigns').diffthis(base)
end, { desc = 'Diff against default branch' })
vim.keymap.set('n', '<leader>gs', '<cmd>15split | 0Git<cr>', { desc = 'Git fugitive status' })
vim.keymap.set('n', '<leader>gd', '<cmd>Gvdiffsplit<cr>', { desc = 'Git diff split' })
vim.keymap.set('n', '<leader>gl', '<cmd>Git log --oneline<cr>', { desc = 'Git log' })
