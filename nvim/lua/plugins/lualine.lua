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

vim.api.nvim_create_autocmd('Progress', {
  group = vim.api.nvim_create_augroup('lualine_progress', { clear = true }),
  desc = 'refresh statusline when progress updates',
  callback = function() require('lualine').refresh { place = { 'statusline' } } end,
})

local function setup()
  require('lualine').setup {
    options = {
      theme = build_theme(),
      component_separators = '',
      section_separators = '',
    },
    sections = {
      lualine_b = { 'branch', 'diff' },
      lualine_c = { { 'filename', path = 1 } },
      lualine_x = { { function() return vim.ui.progress_status():gsub('%%', '%%%%') end, color = 'Comment' }, 'diagnostics' },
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
