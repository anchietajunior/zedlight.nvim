local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    -- mini.statusline
    MiniStatuslineFilename = { fg = colors.editor.foreground, bold = true },
    MiniStatuslineDevinfo = { fg = colors.ui.text_muted },
    MiniStatuslineFileinfo = { fg = colors.ui.text_muted },
    MiniStatuslineInactive = { fg = colors.ui.text_muted },
    MiniStatuslineModeNormal = { fg = colors.editor.background, bg = colors.syntax.func, bold = true },
    MiniStatuslineModeInsert = { fg = colors.editor.background, bg = colors.status.success, bold = true },
    MiniStatuslineModeVisual = { fg = colors.editor.background, bg = colors.syntax.keyword, bold = true },
    MiniStatuslineModeReplace = { fg = colors.editor.background, bg = colors.status.error, bold = true },
    MiniStatuslineModeCommand = { fg = colors.editor.background, bg = colors.status.warning, bold = true },

    -- mini.tabline
    MiniTablineCurrent = { fg = colors.editor.foreground, bg = colors.editor.background, bold = true },
    MiniTablineVisible = { fg = colors.editor.foreground, bg = colors.ui.background },
    MiniTablineHidden = { fg = colors.ui.text_muted, bg = colors.ui.background },
    MiniTablineModifiedCurrent = { fg = colors.git.change, bg = colors.editor.background, bold = true },
    MiniTablineModifiedVisible = { fg = colors.git.change, bg = colors.ui.background },
    MiniTablineModifiedHidden = { fg = colors.git.change, bg = colors.ui.background },
    MiniTablineFill = { bg = colors.ui.background },
    MiniTablineTabpagesection = { fg = colors.editor.background, bg = colors.syntax.func, bold = true },

    -- mini.indentscope
    MiniIndentscopeSymbol = { fg = colors.ui.border },
  }
end

return M
