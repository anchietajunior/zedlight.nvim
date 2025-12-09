local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    MasonHeader = { fg = colors.editor.background, bg = colors.syntax.func, bold = true },
    MasonHeaderSecondary = { fg = colors.editor.background, bg = colors.syntax.keyword, bold = true },

    MasonHighlight = { fg = colors.syntax.func },
    MasonHighlightBlock = { fg = colors.editor.background, bg = colors.syntax.func },
    MasonHighlightBlockBold = { fg = colors.editor.background, bg = colors.syntax.func, bold = true },

    MasonMuted = { fg = colors.ui.text_muted },
    MasonMutedBlock = { fg = colors.ui.text_muted, bg = colors.ui.background },
  }
end

return M
