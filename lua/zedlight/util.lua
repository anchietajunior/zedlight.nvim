local M = {}

---Blend two colors together
---@param fg string Foreground color
---@param bg string Background color
---@param alpha number Between 0 and 1
---@return string
function M.blend(fg, bg, alpha)
  local function hex_to_rgb(hex)
    hex = hex:gsub("#", "")
    return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
  end

  local function rgb_to_hex(r, g, b)
    return string.format("#%02x%02x%02x", r, g, b)
  end

  local fg_r, fg_g, fg_b = hex_to_rgb(fg)
  local bg_r, bg_g, bg_b = hex_to_rgb(bg)

  local r = math.floor(fg_r * alpha + bg_r * (1 - alpha))
  local g = math.floor(fg_g * alpha + bg_g * (1 - alpha))
  local b = math.floor(fg_b * alpha + bg_b * (1 - alpha))

  return rgb_to_hex(r, g, b)
end

---Darken a color
---@param hex string Color in hex format
---@param amount number Amount to darken (0-1)
---@return string
function M.darken(hex, amount)
  return M.blend(hex, "#000000", 1 - amount)
end

---Lighten a color
---@param hex string Color in hex format
---@param amount number Amount to lighten (0-1)
---@return string
function M.lighten(hex, amount)
  return M.blend(hex, "#ffffff", 1 - amount)
end

---Set a highlight group
---@param group string Highlight group name
---@param hl table Highlight definition
function M.highlight(group, hl)
  vim.api.nvim_set_hl(0, group, hl)
end

---Link a highlight group to another
---@param group string Highlight group name
---@param link string Target group to link to
function M.link(group, link)
  vim.api.nvim_set_hl(0, group, { link = link })
end

---Check if a plugin is loaded
---@param config ZedLightConfig
---@param plugin string Plugin name
---@return boolean
function M.plugin_is_loaded(config, plugin)
  -- Check explicit config
  if config.plugins[plugin] ~= nil then
    return config.plugins[plugin]
  end

  -- Auto-detect if enabled
  if config.plugins.auto then
    return package.loaded[plugin] ~= nil
  end

  -- Enable all if not using lazy.nvim
  return config.plugins.all
end

return M
