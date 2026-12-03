vim.pack.add {
  { src = 'https://github.com/Saghen/blink.cmp', version = 'v1.10.2' },
  { src = 'https://github.com/rafamadriz/friendly-snippets' },
}

require('blink.cmp').setup {
  completion = {
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 200,
      window = { scrollbar = false },
    },
    menu = {
      scrollbar = false,
      draw = {
        treesitter = { 'lsp' },
        gap = 2,
        columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } },
      },
    },
  },
  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },
  signature = { enabled = true },
}
