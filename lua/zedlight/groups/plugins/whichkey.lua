local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local float_bg = config.styles.floats == "transparent" and colors.none or colors.editor.background

  return {
    WhichKey = { fg = colors.syntax.keyword, bold = true },
    WhichKeyGroup = { fg = colors.syntax.func },
    WhichKeyDesc = { fg = colors.editor.foreground },
    WhichKeySeparator = { fg = colors.ui.text_muted },
    WhichKeyFloat = { bg = float_bg },
    WhichKeyBorder = { fg = colors.ui.border, bg = float_bg },
    WhichKeyValue = { fg = colors.syntax.string },
  }
end

return M
