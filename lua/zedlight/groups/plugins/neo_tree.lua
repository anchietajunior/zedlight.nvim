local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local sidebar_bg = config.styles.sidebars == "transparent" and colors.none or colors.ui.background

  return {
    NeoTreeNormal = { fg = colors.editor.foreground, bg = sidebar_bg },
    NeoTreeNormalNC = { fg = colors.editor.foreground, bg = sidebar_bg },
    NeoTreeBorder = { fg = colors.ui.border, bg = sidebar_bg },

    NeoTreeDirectoryIcon = { fg = colors.syntax.func },
    NeoTreeDirectoryName = { fg = colors.syntax.func },
    NeoTreeFileName = { fg = colors.editor.foreground },
    NeoTreeFileIcon = { fg = colors.ui.icon },

    NeoTreeGitAdded = { fg = colors.git.add },
    NeoTreeGitConflict = { fg = colors.git.conflict },
    NeoTreeGitDeleted = { fg = colors.git.delete },
    NeoTreeGitModified = { fg = colors.git.change },
    NeoTreeGitUntracked = { fg = colors.ui.text_muted },

    NeoTreeIndentMarker = { fg = colors.ui.border_variant },
    NeoTreeRootName = { fg = colors.syntax.func, bold = true },
  }
end

return M
