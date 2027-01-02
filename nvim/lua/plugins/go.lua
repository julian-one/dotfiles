vim.pack.add {
  { src = 'https://github.com/nvim-lua/plenary.nvim' },
  { src = 'https://github.com/olexsmir/gopher.nvim' },
}

vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('gopher_keymaps', { clear = true }),
  pattern = 'go',
  callback = function(ev)
    local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { buffer = ev.buf, desc = desc }) end
    map('<leader>ce', '<cmd>GoIfErr<cr>', 'Go: insert if err')
    map('<leader>cj', '<cmd>GoTagAdd json<cr>', 'Go: add json tags')
    map('<leader>cy', '<cmd>GoTagAdd yaml<cr>', 'Go: add yaml tags')
    map('<leader>ct', '<cmd>GoTestAdd<cr>', 'Go: generate test')
    map('<leader>cT', '<cmd>GoTestsAll<cr>', 'Go: generate all tests')
    map('<leader>ci', ':GoImpl ', 'Go: implement interface')
  end,
})
