vim.pack.add {
  { src = 'https://github.com/Mofiqul/vscode.nvim' },
}

require('vscode').setup {
  transparent = true,
  group_overrides = {
    StatusLine = { bg = 'NONE' },
    StatusLineNC = { bg = 'NONE' },
  },
}

vim.cmd.colorscheme 'vscode'
