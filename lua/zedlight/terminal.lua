local M = {}

---Setup terminal colors
---@param colors ColorScheme
---@param config ZedLightConfig
function M.setup(colors, config)
  if not config.terminal_colors then
    return
  end

  -- ANSI colors (0-7)
  vim.g.terminal_color_0 = colors.ui.background        -- Black
  vim.g.terminal_color_1 = colors.status.error         -- Red
  vim.g.terminal_color_2 = colors.status.success       -- Green
  vim.g.terminal_color_3 = colors.status.warning       -- Yellow
  vim.g.terminal_color_4 = colors.syntax.func          -- Blue
  vim.g.terminal_color_5 = colors.syntax.keyword       -- Magenta
  vim.g.terminal_color_6 = colors.syntax.type          -- Cyan
  vim.g.terminal_color_7 = colors.editor.foreground    -- White

  -- Bright colors (8-15)
  vim.g.terminal_color_8 = colors.ui.text_muted        -- Bright Black (Gray)
  vim.g.terminal_color_9 = colors.status.error         -- Bright Red
  vim.g.terminal_color_10 = colors.status.success      -- Bright Green
  vim.g.terminal_color_11 = colors.status.warning      -- Bright Yellow
  vim.g.terminal_color_12 = colors.syntax.func         -- Bright Blue
  vim.g.terminal_color_13 = colors.syntax.keyword      -- Bright Magenta
  vim.g.terminal_color_14 = colors.syntax.type         -- Bright Cyan
  vim.g.terminal_color_15 = colors.editor.foreground   -- Bright White
end

return M
