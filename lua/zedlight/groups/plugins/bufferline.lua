local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local bg = config.transparent and colors.none or colors.editor.background

  return {
    BufferLineIndicatorSelected = { fg = colors.syntax.func },
    BufferLineFill = { bg = colors.ui.background },

    BufferLineBackground = { fg = colors.ui.text_muted, bg = colors.ui.background },
    BufferLineBuffer = { fg = colors.ui.text_muted, bg = colors.ui.background },
    BufferLineBufferSelected = { fg = colors.editor.foreground, bg = bg, bold = true },
    BufferLineBufferVisible = { fg = colors.editor.foreground, bg = colors.ui.background },

    BufferLineTab = { fg = colors.ui.text_muted, bg = colors.ui.background },
    BufferLineTabSelected = { fg = colors.editor.foreground, bg = bg },
    BufferLineTabClose = { fg = colors.status.error, bg = colors.ui.background },

    BufferLineSeparator = { fg = colors.ui.border, bg = colors.ui.background },
    BufferLineSeparatorSelected = { fg = colors.ui.border, bg = bg },
    BufferLineSeparatorVisible = { fg = colors.ui.border, bg = colors.ui.background },

    BufferLineModified = { fg = colors.git.change, bg = colors.ui.background },
    BufferLineModifiedSelected = { fg = colors.git.change, bg = bg },
    BufferLineModifiedVisible = { fg = colors.git.change, bg = colors.ui.background },
  }
end

return M
