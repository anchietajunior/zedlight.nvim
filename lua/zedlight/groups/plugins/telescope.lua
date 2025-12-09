local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local prompt_bg = colors.ui.background
  local results_bg = colors.editor.background
  local preview_bg = colors.editor.background

  if config.transparent then
    results_bg = colors.none
    preview_bg = colors.none
  end

  return {
    TelescopeNormal = { fg = colors.editor.foreground, bg = results_bg },
    TelescopeBorder = { fg = colors.ui.border, bg = results_bg },

    TelescopePromptNormal = { fg = colors.editor.foreground, bg = prompt_bg },
    TelescopePromptBorder = { fg = colors.ui.border, bg = prompt_bg },
    TelescopePromptTitle = { fg = colors.ui.text, bg = prompt_bg, bold = true },
    TelescopePromptPrefix = { fg = colors.syntax.func, bg = prompt_bg },
    TelescopePromptCounter = { fg = colors.ui.text_muted, bg = prompt_bg },

    TelescopePreviewNormal = { bg = preview_bg },
    TelescopePreviewBorder = { fg = colors.ui.border, bg = preview_bg },
    TelescopePreviewTitle = { fg = colors.ui.text, bg = preview_bg, bold = true },

    TelescopeResultsNormal = { bg = results_bg },
    TelescopeResultsBorder = { fg = colors.ui.border, bg = results_bg },
    TelescopeResultsTitle = { fg = colors.ui.text, bg = results_bg, bold = true },

    TelescopeSelection = { fg = colors.editor.foreground, bg = colors.editor.selection_bg },
    TelescopeSelectionCaret = { fg = colors.syntax.func, bg = colors.editor.selection_bg },
    TelescopeMultiSelection = { fg = colors.ui.text_muted, bg = colors.editor.selection_bg },

    TelescopeMatching = { fg = colors.syntax.func, bold = true },
  }
end

return M
