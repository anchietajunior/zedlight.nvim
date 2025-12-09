local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    LazyButton = { bg = colors.ui.background },
    LazyButtonActive = { bg = colors.editor.selection_bg, bold = true },

    LazyH1 = { fg = colors.syntax.func, bold = true },
    LazyH2 = { fg = colors.syntax.keyword, bold = true },

    LazyProgressDone = { fg = colors.status.success },
    LazyProgressTodo = { fg = colors.ui.text_muted },

    LazySpecial = { fg = colors.syntax.attribute },
    LazyCommit = { fg = colors.syntax.string },
    LazyReasonPlugin = { fg = colors.syntax.keyword },
    LazyReasonRuntime = { fg = colors.syntax.type },
    LazyReasonSource = { fg = colors.syntax.func },
  }
end

return M
