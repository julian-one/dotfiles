vim.pack.add {
  { src = 'https://github.com/stevearc/conform.nvim' },
}

local prettier = { 'prettierd', 'prettier', stop_after_first = true }

local formatters_by_ft = {
  go = { 'goimports', 'golines' },
  lua = { 'stylua' },
  sql = { 'sql_formatter' },
  javascript = prettier,
  typescript = prettier,
  svelte = prettier,
  json = prettier,
  jsonc = prettier,
  yaml = prettier,
  markdown = prettier,
  html = prettier,
  css = prettier,
  ['*'] = { 'codespell' },
  ['_'] = { 'trim_whitespace' },
}

require('conform').setup {
  formatters_by_ft = formatters_by_ft,
  format_on_save = function(bufnr)
    local has_ft_formatter = formatters_by_ft[vim.bo[bufnr].filetype] ~= nil
    return {
      lsp_format = has_ft_formatter and 'never' or 'first',
      timeout_ms = 5000,
    }
  end,
  formatters = {
    golines = {
      prepend_args = { '--base-formatter=gofumpt' },
    },
    sql_formatter = {
      prepend_args = {
        '--language',
        'postgresql',
        '--config',
        vim.json.encode {
          keywordCase = 'upper',
          functionCase = 'lower',
          dataTypeCase = 'lower',
          identifierCase = 'preserve',
          tabWidth = 2,
        },
      },
    },
  },
}
