vim.pack.add {
  { src = 'https://github.com/NMAC427/guess-indent.nvim' },
  { src = 'https://github.com/OXY2DEV/markview.nvim' },
  { src = 'https://github.com/mawkler/modicator.nvim' },
}

require('guess-indent').setup {}
require('markview').setup(require('markview.presets').no_nerd_fonts)
require('modicator').setup {
  highlights = {
    defaults = { bold = true },
  },
  integration = {
    lualine = { highlight = 'fg' },
  },
}
