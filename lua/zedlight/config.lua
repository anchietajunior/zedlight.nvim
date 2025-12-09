local M = {}

---@class ZedLightConfig
---@field transparent boolean Enable transparent background
---@field terminal_colors boolean Configure terminal colors
---@field styles ZedLightStyles Style configuration
---@field on_colors fun(colors: ColorScheme)|nil Override colors
---@field on_highlights fun(highlights: Highlights, colors: ColorScheme)|nil Override highlights
---@field plugins ZedLightPlugins Plugin integration configuration

---@class ZedLightStyles
---@field comments table Style for comments
---@field keywords table Style for keywords
---@field functions table Style for functions
---@field variables table Style for variables
---@field sidebars string Sidebar transparency: "dark", "transparent"
---@field floats string Float transparency: "dark", "transparent"

---@class ZedLightPlugins
---@field all boolean Enable all plugins when not using lazy.nvim
---@field auto boolean Auto-detect loaded plugins
---@field [string] boolean Enable/disable specific plugins

---@type ZedLightConfig
M.defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = {},
    variables = {},
    sidebars = "dark",
    floats = "dark",
  },
  plugins = {
    all = package.loaded.lazy == nil,
    auto = true,
  },
  on_colors = nil,
  on_highlights = nil,
}

---@type ZedLightConfig
M.options = {}

---@param options? ZedLightConfig
function M.setup(options)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, options or {})
end

---@param options? ZedLightConfig
---@return ZedLightConfig
function M.extend(options)
  return vim.tbl_deep_extend("force", {}, M.options, options or {})
end

M.setup()

return M
