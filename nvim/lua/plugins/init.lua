require 'plugins.colorscheme'
require 'plugins.icons'
require 'plugins.which-key'
require 'plugins.treesitter'
require 'plugins.git'
require 'plugins.diagnostics'
require 'plugins.rainbow'
require 'plugins.blink'
require 'plugins.lsp'
require 'plugins.go'
require 'plugins.lualine'
require 'plugins.telescope'
require 'plugins.grug-far'
require 'plugins.conform'
require 'plugins.oil'
require 'plugins.tmux'
require 'plugins.ui'

local function remove_unused_plugins()
  local unused_plugin_names = {}

  for _, plugin in ipairs(vim.pack.get()) do
    if not plugin.active then
      table.insert(unused_plugin_names, plugin.spec.name)
    end
  end

  if #unused_plugin_names == 0 then
    return
  end

  vim.pack.del(unused_plugin_names)
  vim.notify('Removed unused plugins: ' .. table.concat(unused_plugin_names, ', '))
end

remove_unused_plugins()
