local M = {}

---@class ColorScheme
---@field ui table UI-related colors
---@field editor table Editor-specific colors
---@field syntax table Syntax highlighting colors
---@field status table Status colors (error, warning, info, success)
---@field git table Git-related colors
---@field diff table Diff colors

---@param config? ZedLightConfig
---@return ColorScheme
function M.setup(config)
  config = config or require("zedlight.config").options

  ---@type ColorScheme
  local colors = {
    -- Base colors
    none = "NONE",

    -- UI Colors (from Zed One Light)
    ui = {
      border = "#c9c9ca",
      border_variant = "#dfdfe0",
      border_focused = "#7d82e8",
      border_selected = "#cbcdf6",
      background = "#dcdcdd",
      text = "#242529",
      text_muted = "#58585a",
      text_accent = "#5c78e2",
      icon = "#242529",
    },

    -- Editor Colors
    editor = {
      foreground = "#242529",
      background = "#fafafa",
      active_line_bg = "#ebebec",
      line_number = "#b4b4bb",
      active_line_number = "#44454b",
      gutter = "#fafafa",
      selection_bg = "#d3d3d4",
      search_bg = "#ffd54f",
      search_fg = "#242529",
      match_bg = "#cbcdf6",
    },

    -- Syntax Colors (from Zed One Light)
    syntax = {
      keyword = "#a449ab",      -- Purple for keywords
      string = "#649f57",       -- Green for strings
      number = "#ad6e25",       -- Orange for numbers
      comment = "#a2a3a7",      -- Gray for comments
      func = "#5b79e3",         -- Blue for functions
      type = "#3882b7",         -- Cyan-blue for types
      variable = "#242529",     -- Default text for variables
      attribute = "#5c78e2",    -- Accent blue for attributes
      constant = "#ad6e25",     -- Orange for constants
      operator = "#242529",     -- Default text for operators
      punctuation = "#58585a",  -- Muted for punctuation
      tag = "#a449ab",          -- Purple for tags
      property = "#3882b7",     -- Cyan-blue for properties
    },

    -- Status Colors (from Zed One Light)
    status = {
      success = "#669f59",
      error = "#d36151",
      warning = "#a48819",
      info = "#5c78e2",
      hint = "#3882b7",
    },

    -- Git Colors
    git = {
      add = "#669f59",
      change = "#a48819",
      delete = "#d36151",
      conflict = "#a449ab",
    },

    -- Diff Colors
    diff = {
      add_bg = "#e6f4e3",
      add_fg = "#669f59",
      change_bg = "#fff9e6",
      change_fg = "#a48819",
      delete_bg = "#fce8e6",
      delete_fg = "#d36151",
      text_bg = "#e3f2fd",
    },
  }

  -- Allow user overrides
  if config.on_colors then
    colors = config.on_colors(colors) or colors
  end

  return colors
end

return M
