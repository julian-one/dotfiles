vim.api.nvim_create_autocmd({ 'TextYankPost', 'TextPutPost' }, {
  group = vim.api.nvim_create_augroup('highlight_yank', { clear = true }),
  pattern = '*',
  desc = 'highlight text on yank and put',
  callback = function() vim.hl.hl_op { timeout = 200 } end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.api.nvim_create_augroup('restore_cursor', { clear = true }),
  callback = function(args)
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      vim.api.nvim_win_set_cursor(0, mark)
      vim.schedule(function() vim.cmd 'normal! zz' end)
    end
  end,
})

vim.api.nvim_create_autocmd('VimResized', {
  group = vim.api.nvim_create_augroup('resize_splits', { clear = true }),
  command = 'wincmd =',
})
local function transparent_background()
  for _, group in ipairs { 'Normal', 'NormalNC', 'SignColumn', 'FoldColumn', 'EndOfBuffer', 'StatusLine', 'StatusLineNC', 'WinSeparator' } do
    vim.api.nvim_set_hl(0, group, vim.tbl_extend('force', vim.api.nvim_get_hl(0, { name = group, link = false }), { bg = 'NONE' }))
  end
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('transparent_background', { clear = true }),
  desc = 'keep the terminal background visible',
  callback = transparent_background,
})
transparent_background()
