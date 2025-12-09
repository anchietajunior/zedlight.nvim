local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    NavicText = { fg = colors.editor.foreground },
    NavicSeparator = { fg = colors.ui.text_muted },

    NavicIconsFile = { fg = colors.syntax.string },
    NavicIconsModule = { fg = colors.syntax.type },
    NavicIconsNamespace = { fg = colors.syntax.type },
    NavicIconsPackage = { fg = colors.syntax.type },
    NavicIconsClass = { fg = colors.syntax.type },
    NavicIconsMethod = { fg = colors.syntax.func },
    NavicIconsProperty = { fg = colors.syntax.property },
    NavicIconsField = { fg = colors.syntax.property },
    NavicIconsConstructor = { fg = colors.syntax.type },
    NavicIconsEnum = { fg = colors.syntax.type },
    NavicIconsInterface = { fg = colors.syntax.type },
    NavicIconsFunction = { fg = colors.syntax.func },
    NavicIconsVariable = { fg = colors.syntax.variable },
    NavicIconsConstant = { fg = colors.syntax.constant },
    NavicIconsString = { fg = colors.syntax.string },
    NavicIconsNumber = { fg = colors.syntax.number },
    NavicIconsBoolean = { fg = colors.syntax.keyword },
    NavicIconsArray = { fg = colors.syntax.type },
    NavicIconsObject = { fg = colors.syntax.type },
    NavicIconsKey = { fg = colors.syntax.property },
    NavicIconsNull = { fg = colors.syntax.keyword },
    NavicIconsEnumMember = { fg = colors.syntax.constant },
    NavicIconsStruct = { fg = colors.syntax.type },
    NavicIconsEvent = { fg = colors.syntax.keyword },
    NavicIconsOperator = { fg = colors.syntax.operator },
    NavicIconsTypeParameter = { fg = colors.syntax.type },
  }
end

return M
