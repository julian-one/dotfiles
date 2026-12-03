vim.pack.add {
  { src = 'https://github.com/nvim-lualine/lualine.nvim' },
}

local function hl_fg(name)
  local fg = vim.api.nvim_get_hl(0, { name = name, link = false }).fg
  return fg and string.format('#%06x', fg) or nil
end

-- Transparent theme: no backgrounds, mode shown by accent colour only.
local function build_theme()
  local fg = hl_fg 'Normal'
  local accents = {
    normal = 'DiagnosticHint',
    insert = 'DiagnosticOk',
    visual = 'DiagnosticInfo',
    replace = 'DiagnosticError',
    command = 'DiagnosticWarn',
    terminal = 'DiagnosticOk',
  }
  local theme = { inactive = { c = { fg = hl_fg 'Comment' or fg, bg = 'NONE' } } }
  for mode, hl in pairs(accents) do
    local accent = hl_fg(hl) or fg
    theme[mode] = {
      a = { fg = accent, bg = 'NONE', gui = 'bold' },
      b = { fg = accent, bg = 'NONE' },
      c = { fg = fg, bg = 'NONE' },
    }
  end
  return theme
end

local lsp_progress = ''

vim.api.nvim_create_autocmd('LspProgress', {
  group = vim.api.nvim_create_augroup('lualine_lsp_progress', { clear = true }),
  desc = 'show running LSP work in the statusline',
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local value = ev.data.params.value
    if not client or type(value) ~= 'table' or value.kind == 'end' then
      lsp_progress = ''
    else
      local percent = value.percentage and value.percentage .. '%%' or nil -- %% because 'statusline' rejects a bare %
      lsp_progress = table.concat(vim.tbl_filter(function(part) return part ~= nil end, { client.name .. ':', value.title, value.message, percent }), ' ')
    end
    require('lualine').refresh { place = { 'statusline' } }
  end,
})

local function setup()
  require('lualine').setup {
    options = {
      theme = build_theme(),
      icons_enabled = false,
      component_separators = '',
      section_separators = '',
    },
    sections = {
      lualine_b = { 'branch', 'diff' },
      lualine_c = { { 'filename', path = 1 } },
      lualine_x = { { function() return lsp_progress end, color = 'Comment' }, 'diagnostics' },
      lualine_y = { 'searchcount' },
    },
    extensions = { 'oil', 'fugitive', 'quickfix' },
  }
end

vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('lualine_theme', { clear = true }),
  desc = 'rebuild lualine theme from the new colorscheme',
  callback = setup,
})
setup()
