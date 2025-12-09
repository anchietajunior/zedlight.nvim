local M = {}

---@param opts? ZedLightConfig
function M.setup(opts)
  opts = opts or {}

  local config = require("zedlight.config").extend(opts)
  local colors = require("zedlight.palette").setup(config)
  local groups = require("zedlight.groups").setup(colors, config)

  -- Apply highlights
  for group, hl in pairs(groups) do
    -- Handle string links
    if type(hl) == "string" then
      hl = { link = hl }
    end
    vim.api.nvim_set_hl(0, group, hl)
  end

  -- User overrides
  if config.on_highlights then
    local user_highlights = config.on_highlights(groups, colors) or {}
    for group, hl in pairs(user_highlights) do
      if type(hl) == "string" then
        hl = { link = hl }
      end
      vim.api.nvim_set_hl(0, group, hl)
    end
  end

  -- Setup terminal colors
  require("zedlight.terminal").setup(colors, config)
end

return M
