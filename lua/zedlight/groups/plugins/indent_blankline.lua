local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    IblIndent = { fg = colors.ui.border_variant },
    IblScope = { fg = colors.ui.border },
    IblWhitespace = { fg = colors.ui.border_variant },
  }
end

return M
