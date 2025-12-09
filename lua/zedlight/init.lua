local M = {}

---Setup zedlight theme
---@param opts? ZedLightConfig
function M.setup(opts)
  require("zedlight.config").setup(opts)
end

---Load zedlight theme
---@param opts? ZedLightConfig
function M.load(opts)
  -- Clear existing highlight groups
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "zedlight"

  local config = require("zedlight.config").extend(opts)
  require("zedlight.theme").setup(config)
end

-- Expose palette for external use
M.palette = require("zedlight.palette")

-- Expose lualine theme
M.lualine = function()
  local config = require("zedlight.config").options
  local colors = require("zedlight.palette").setup(config)
  return require("zedlight.groups.plugins.lualine").get_theme(colors, config)
end

return M
