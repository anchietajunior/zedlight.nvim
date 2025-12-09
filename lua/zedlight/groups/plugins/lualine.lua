local M = {}

---Get lualine theme
---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.get_theme(colors, config)
  local bg = config.transparent and colors.none or colors.ui.background

  return {
    normal = {
      a = { fg = colors.editor.background, bg = colors.syntax.func, gui = "bold" },
      b = { fg = colors.editor.foreground, bg = bg },
      c = { fg = colors.ui.text_muted, bg = bg },
    },
    insert = {
      a = { fg = colors.editor.background, bg = colors.status.success, gui = "bold" },
    },
    visual = {
      a = { fg = colors.editor.background, bg = colors.syntax.keyword, gui = "bold" },
    },
    replace = {
      a = { fg = colors.editor.background, bg = colors.status.error, gui = "bold" },
    },
    command = {
      a = { fg = colors.editor.background, bg = colors.status.warning, gui = "bold" },
    },
    inactive = {
      a = { fg = colors.ui.text_muted, bg = bg },
      b = { fg = colors.ui.text_muted, bg = bg },
      c = { fg = colors.ui.text_muted, bg = bg },
    },
  }
end

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  -- Return empty table as lualine uses get_theme() directly
  return {}
end

return M
