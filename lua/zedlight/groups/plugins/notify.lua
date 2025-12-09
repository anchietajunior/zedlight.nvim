local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local float_bg = config.styles.floats == "transparent" and colors.none or colors.editor.background

  return {
    NotifyERRORBorder = { fg = colors.status.error, bg = float_bg },
    NotifyWARNBorder = { fg = colors.status.warning, bg = float_bg },
    NotifyINFOBorder = { fg = colors.status.info, bg = float_bg },
    NotifyDEBUGBorder = { fg = colors.status.hint, bg = float_bg },
    NotifyTRACEBorder = { fg = colors.syntax.keyword, bg = float_bg },

    NotifyERRORIcon = { fg = colors.status.error },
    NotifyWARNIcon = { fg = colors.status.warning },
    NotifyINFOIcon = { fg = colors.status.info },
    NotifyDEBUGIcon = { fg = colors.status.hint },
    NotifyTRACEIcon = { fg = colors.syntax.keyword },

    NotifyERRORTitle = { fg = colors.status.error },
    NotifyWARNTitle = { fg = colors.status.warning },
    NotifyINFOTitle = { fg = colors.status.info },
    NotifyDEBUGTitle = { fg = colors.status.hint },
    NotifyTRACETitle = { fg = colors.syntax.keyword },

    NotifyBackground = { bg = float_bg },
  }
end

return M
