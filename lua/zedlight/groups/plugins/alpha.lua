local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    AlphaHeader = { fg = colors.syntax.func },
    AlphaButtons = { fg = colors.syntax.keyword },
    AlphaShortcut = { fg = colors.syntax.string },
    AlphaFooter = { fg = colors.ui.text_muted, italic = true },
  }
end

return M
