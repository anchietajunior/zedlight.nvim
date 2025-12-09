local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    -- Comments
    Comment = vim.tbl_extend("force", { fg = colors.syntax.comment }, config.styles.comments or {}),

    -- Constants
    Constant = { fg = colors.syntax.constant },
    String = { fg = colors.syntax.string },
    Character = { link = "String" },
    Number = { fg = colors.syntax.number },
    Boolean = { fg = colors.syntax.keyword },
    Float = { link = "Number" },

    -- Identifiers
    Identifier = vim.tbl_extend("force", { fg = colors.syntax.variable }, config.styles.variables or {}),
    Function = vim.tbl_extend("force", { fg = colors.syntax.func }, config.styles.functions or {}),

    -- Statements
    Statement = vim.tbl_extend("force", { fg = colors.syntax.keyword }, config.styles.keywords or {}),
    Conditional = { link = "Statement" },
    Repeat = { link = "Statement" },
    Label = { link = "Statement" },
    Operator = { fg = colors.syntax.operator },
    Keyword = { link = "Statement" },
    Exception = { link = "Statement" },

    -- PreProc
    PreProc = { fg = colors.syntax.attribute },
    Include = { link = "PreProc" },
    Define = { link = "PreProc" },
    Macro = { link = "PreProc" },
    PreCondit = { link = "PreProc" },

    -- Types
    Type = { fg = colors.syntax.type },
    StorageClass = { link = "Type" },
    Structure = { link = "Type" },
    Typedef = { link = "Type" },

    -- Special
    Special = { fg = colors.syntax.attribute },
    SpecialChar = { link = "Special" },
    Tag = { fg = colors.syntax.tag },
    Delimiter = { fg = colors.syntax.punctuation },
    SpecialComment = { fg = colors.ui.text_muted, italic = true },
    Debug = { fg = colors.status.warning },

    -- Underlined
    Underlined = { underline = true },

    -- Ignore
    Ignore = { fg = colors.ui.text_muted },

    -- Error
    Error = { fg = colors.status.error },

    -- Todo
    Todo = { fg = colors.status.warning, bold = true },
  }
end

return M
