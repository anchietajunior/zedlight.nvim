local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    GitSignsAdd = { fg = colors.git.add },
    GitSignsChange = { fg = colors.git.change },
    GitSignsDelete = { fg = colors.git.delete },

    GitSignsAddNr = { fg = colors.git.add },
    GitSignsChangeNr = { fg = colors.git.change },
    GitSignsDeleteNr = { fg = colors.git.delete },

    GitSignsAddLn = { bg = colors.diff.add_bg },
    GitSignsChangeLn = { bg = colors.diff.change_bg },
    GitSignsDeleteLn = { bg = colors.diff.delete_bg },

    GitSignsCurrentLineBlame = { fg = colors.ui.text_muted, italic = true },
  }
end

return M
