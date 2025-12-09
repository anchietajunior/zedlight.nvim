local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local util = require("zedlight.util")
  local groups = {}

  -- Core groups
  groups = vim.tbl_extend("force", groups, require("zedlight.groups.editor").setup(colors, config))
  groups = vim.tbl_extend("force", groups, require("zedlight.groups.syntax").setup(colors, config))
  groups = vim.tbl_extend("force", groups, require("zedlight.groups.treesitter").setup(colors, config))
  groups = vim.tbl_extend("force", groups, require("zedlight.groups.lsp").setup(colors, config))
  groups = vim.tbl_extend("force", groups, require("zedlight.groups.diagnostic").setup(colors, config))

  -- Plugin groups
  local plugins = {
    "telescope",
    "cmp",
    "gitsigns",
    "lualine",
    "whichkey",
    "notify",
    "indent_blankline",
    "neo_tree",
    "bufferline",
    "alpha",
    "lazy",
    "mason",
    "mini",
    "navic",
  }

  for _, plugin in ipairs(plugins) do
    if util.plugin_is_loaded(config, plugin) then
      local ok, plugin_groups = pcall(require, "zedlight.groups.plugins." .. plugin)
      if ok and type(plugin_groups.setup) == "function" then
        groups = vim.tbl_extend("force", groups, plugin_groups.setup(colors, config))
      end
    end
  end

  return groups
end

return M
