local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    -- Main
    CmpNormal = { fg = colors.editor.foreground, bg = colors.editor.background },
    CmpBorder = { fg = colors.ui.border, bg = colors.editor.background },

    -- Item
    CmpItemAbbrDeprecated = { fg = colors.ui.text_muted, strikethrough = true },
    CmpItemAbbrMatch = { fg = colors.syntax.func, bold = true },
    CmpItemAbbrMatchFuzzy = { link = "CmpItemAbbrMatch" },

    -- Kind (VS Code-like)
    CmpItemKind = { fg = colors.syntax.type },
    CmpItemKindText = { fg = colors.editor.foreground },
    CmpItemKindMethod = { fg = colors.syntax.func },
    CmpItemKindFunction = { fg = colors.syntax.func },
    CmpItemKindConstructor = { fg = colors.syntax.type },
    CmpItemKindField = { fg = colors.syntax.property },
    CmpItemKindVariable = { fg = colors.syntax.variable },
    CmpItemKindClass = { fg = colors.syntax.type },
    CmpItemKindInterface = { fg = colors.syntax.type },
    CmpItemKindModule = { fg = colors.syntax.type },
    CmpItemKindProperty = { fg = colors.syntax.property },
    CmpItemKindUnit = { fg = colors.syntax.number },
    CmpItemKindValue = { fg = colors.syntax.constant },
    CmpItemKindEnum = { fg = colors.syntax.type },
    CmpItemKindKeyword = { fg = colors.syntax.keyword },
    CmpItemKindSnippet = { fg = colors.syntax.string },
    CmpItemKindColor = { fg = colors.syntax.constant },
    CmpItemKindFile = { fg = colors.syntax.string },
    CmpItemKindReference = { fg = colors.syntax.property },
    CmpItemKindFolder = { fg = colors.syntax.func },
    CmpItemKindEnumMember = { fg = colors.syntax.constant },
    CmpItemKindConstant = { fg = colors.syntax.constant },
    CmpItemKindStruct = { fg = colors.syntax.type },
    CmpItemKindEvent = { fg = colors.syntax.keyword },
    CmpItemKindOperator = { fg = colors.syntax.operator },
    CmpItemKindTypeParameter = { fg = colors.syntax.type },

    -- Menu
    CmpItemMenu = { fg = colors.ui.text_muted, italic = true },
  }
end

return M
