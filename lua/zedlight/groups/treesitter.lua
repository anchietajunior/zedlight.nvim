local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    -- Identifiers
    ["@variable"] = vim.tbl_extend("force", { fg = colors.syntax.variable }, config.styles.variables or {}),
    ["@variable.builtin"] = { fg = colors.syntax.keyword, italic = true },
    ["@variable.parameter"] = { fg = colors.syntax.variable },
    ["@variable.parameter.builtin"] = { fg = colors.syntax.keyword, italic = true },
    ["@variable.member"] = { fg = colors.syntax.property },

    -- Constants
    ["@constant"] = { fg = colors.syntax.constant },
    ["@constant.builtin"] = { fg = colors.syntax.keyword },
    ["@constant.macro"] = { link = "@constant" },

    -- Modules
    ["@module"] = { fg = colors.syntax.type },
    ["@module.builtin"] = { fg = colors.syntax.keyword },
    ["@label"] = { fg = colors.syntax.keyword },

    -- Literals
    ["@string"] = { fg = colors.syntax.string },
    ["@string.documentation"] = { fg = colors.syntax.comment },
    ["@string.regexp"] = { fg = colors.syntax.string },
    ["@string.escape"] = { fg = colors.syntax.attribute },
    ["@string.special"] = { link = "Special" },
    ["@string.special.symbol"] = { fg = colors.syntax.constant },
    ["@string.special.url"] = { fg = colors.syntax.func, underline = true },
    ["@string.special.path"] = { fg = colors.syntax.string },

    ["@character"] = { link = "Character" },
    ["@character.special"] = { link = "SpecialChar" },

    ["@boolean"] = { fg = colors.syntax.keyword },
    ["@number"] = { fg = colors.syntax.number },
    ["@number.float"] = { link = "@number" },

    -- Types
    ["@type"] = { fg = colors.syntax.type },
    ["@type.builtin"] = { fg = colors.syntax.keyword },
    ["@type.definition"] = { link = "@type" },

    ["@attribute"] = { fg = colors.syntax.attribute },
    ["@attribute.builtin"] = { fg = colors.syntax.attribute },
    ["@property"] = { fg = colors.syntax.property },

    -- Functions
    ["@function"] = vim.tbl_extend("force", { fg = colors.syntax.func }, config.styles.functions or {}),
    ["@function.builtin"] = { fg = colors.syntax.func },
    ["@function.call"] = { link = "@function" },
    ["@function.macro"] = { fg = colors.syntax.attribute },
    ["@function.method"] = { link = "@function" },
    ["@function.method.call"] = { link = "@function" },

    ["@constructor"] = { fg = colors.syntax.type },

    -- Keywords
    ["@keyword"] = vim.tbl_extend("force", { fg = colors.syntax.keyword }, config.styles.keywords or {}),
    ["@keyword.coroutine"] = { link = "@keyword" },
    ["@keyword.function"] = { link = "@keyword" },
    ["@keyword.operator"] = { link = "@keyword" },
    ["@keyword.import"] = { link = "@keyword" },
    ["@keyword.type"] = { link = "@keyword" },
    ["@keyword.modifier"] = { link = "@keyword" },
    ["@keyword.repeat"] = { link = "@keyword" },
    ["@keyword.return"] = { link = "@keyword" },
    ["@keyword.debug"] = { link = "@keyword" },
    ["@keyword.exception"] = { link = "@keyword" },
    ["@keyword.conditional"] = { link = "@keyword" },
    ["@keyword.conditional.ternary"] = { link = "@keyword" },
    ["@keyword.directive"] = { link = "@keyword" },
    ["@keyword.directive.define"] = { link = "@keyword" },

    -- Operators
    ["@operator"] = { fg = colors.syntax.operator },

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = colors.syntax.punctuation },
    ["@punctuation.bracket"] = { fg = colors.syntax.punctuation },
    ["@punctuation.special"] = { fg = colors.syntax.attribute },

    -- Comments
    ["@comment"] = vim.tbl_extend("force", { fg = colors.syntax.comment }, config.styles.comments or {}),
    ["@comment.documentation"] = { link = "@comment" },
    ["@comment.error"] = { fg = colors.status.error },
    ["@comment.warning"] = { fg = colors.status.warning },
    ["@comment.todo"] = { fg = colors.status.warning, bold = true },
    ["@comment.note"] = { fg = colors.status.hint },

    -- Markup (for markdown, etc.)
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },

    ["@markup.heading"] = { fg = colors.syntax.func, bold = true },
    ["@markup.heading.1"] = { fg = colors.syntax.func, bold = true },
    ["@markup.heading.2"] = { fg = colors.syntax.type, bold = true },
    ["@markup.heading.3"] = { fg = colors.syntax.keyword, bold = true },
    ["@markup.heading.4"] = { fg = colors.syntax.property, bold = true },
    ["@markup.heading.5"] = { fg = colors.syntax.string, bold = true },
    ["@markup.heading.6"] = { fg = colors.syntax.comment, bold = true },

    ["@markup.quote"] = { fg = colors.ui.text_muted, italic = true },
    ["@markup.math"] = { fg = colors.syntax.number },

    ["@markup.link"] = { fg = colors.syntax.func },
    ["@markup.link.label"] = { fg = colors.syntax.string },
    ["@markup.link.url"] = { fg = colors.syntax.func, underline = true },

    ["@markup.raw"] = { fg = colors.syntax.string },
    ["@markup.raw.block"] = { fg = colors.syntax.string },

    ["@markup.list"] = { fg = colors.syntax.keyword },
    ["@markup.list.checked"] = { fg = colors.status.success },
    ["@markup.list.unchecked"] = { fg = colors.ui.text_muted },

    -- Tags (HTML/XML)
    ["@tag"] = { fg = colors.syntax.tag },
    ["@tag.builtin"] = { link = "@tag" },
    ["@tag.attribute"] = { fg = colors.syntax.property },
    ["@tag.delimiter"] = { fg = colors.syntax.punctuation },

    -- Diff
    ["@diff.plus"] = { link = "DiffAdd" },
    ["@diff.minus"] = { link = "DiffDelete" },
    ["@diff.delta"] = { link = "DiffChange" },
  }
end

return M
