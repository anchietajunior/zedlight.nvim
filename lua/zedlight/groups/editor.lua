local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  local util = require("zedlight.util")

  local bg = config.transparent and colors.none or colors.editor.background
  local sidebar_bg = config.styles.sidebars == "transparent" and colors.none or colors.ui.background
  local float_bg = config.styles.floats == "transparent" and colors.none or colors.editor.background

  return {
    -- Base
    Normal = { fg = colors.editor.foreground, bg = bg },
    NormalFloat = { fg = colors.editor.foreground, bg = float_bg },
    NormalNC = { fg = colors.editor.foreground, bg = bg },

    -- Cursor
    Cursor = { fg = colors.editor.background, bg = colors.editor.foreground },
    lCursor = { link = "Cursor" },
    CursorIM = { link = "Cursor" },
    TermCursor = { link = "Cursor" },
    TermCursorNC = { fg = colors.editor.foreground, bg = colors.none },

    -- Lines
    CursorLine = { bg = colors.editor.active_line_bg },
    CursorLineNr = { fg = colors.editor.active_line_number, bold = true },
    LineNr = { fg = colors.editor.line_number },
    LineNrAbove = { link = "LineNr" },
    LineNrBelow = { link = "LineNr" },

    -- Columns
    ColorColumn = { bg = colors.editor.active_line_bg },
    CursorColumn = { link = "CursorLine" },
    SignColumn = { fg = colors.editor.line_number, bg = bg },
    FoldColumn = { fg = colors.editor.line_number, bg = bg },

    -- Folds
    Folded = { fg = colors.ui.text_muted, bg = colors.ui.background },

    -- Visual
    Visual = { bg = colors.editor.selection_bg },
    VisualNOS = { link = "Visual" },

    -- Search
    Search = { fg = colors.editor.search_fg, bg = colors.editor.search_bg },
    IncSearch = { fg = colors.editor.search_fg, bg = colors.status.warning },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = colors.editor.foreground, bg = colors.status.error },

    -- Pmenu (Popup menu)
    Pmenu = { fg = colors.editor.foreground, bg = float_bg },
    PmenuSel = { fg = colors.editor.foreground, bg = colors.editor.selection_bg },
    PmenuSbar = { bg = util.lighten(float_bg, 0.05) },
    PmenuThumb = { bg = colors.ui.border },
    PmenuKind = { fg = colors.syntax.type, bg = float_bg },
    PmenuKindSel = { fg = colors.syntax.type, bg = colors.editor.selection_bg },
    PmenuExtra = { fg = colors.ui.text_muted, bg = float_bg },
    PmenuExtraSel = { fg = colors.ui.text_muted, bg = colors.editor.selection_bg },

    -- Status line
    StatusLine = { fg = colors.editor.foreground, bg = colors.ui.background },
    StatusLineNC = { fg = colors.ui.text_muted, bg = colors.ui.background },

    -- Tab line
    TabLine = { fg = colors.ui.text_muted, bg = sidebar_bg },
    TabLineFill = { bg = sidebar_bg },
    TabLineSel = { fg = colors.editor.foreground, bg = bg, bold = true },

    -- Window
    WinSeparator = { fg = colors.ui.border, bg = bg },
    VertSplit = { link = "WinSeparator" },
    WinBar = { fg = colors.editor.foreground, bg = bg },
    WinBarNC = { fg = colors.ui.text_muted, bg = bg },

    -- Spell
    SpellBad = { sp = colors.status.error, undercurl = true },
    SpellCap = { sp = colors.status.warning, undercurl = true },
    SpellLocal = { sp = colors.status.info, undercurl = true },
    SpellRare = { sp = colors.status.hint, undercurl = true },

    -- Diff
    DiffAdd = { bg = colors.diff.add_bg },
    DiffChange = { bg = colors.diff.change_bg },
    DiffDelete = { fg = colors.diff.delete_fg, bg = colors.diff.delete_bg },
    DiffText = { bg = colors.diff.text_bg },

    -- Messages
    ErrorMsg = { fg = colors.status.error },
    WarningMsg = { fg = colors.status.warning },
    ModeMsg = { fg = colors.ui.text_muted, bold = true },
    MoreMsg = { fg = colors.status.info },
    Question = { fg = colors.status.info },

    -- Misc
    Directory = { fg = colors.syntax.func },
    Title = { fg = colors.syntax.func, bold = true },
    NonText = { fg = colors.ui.text_muted },
    Whitespace = { fg = colors.ui.border_variant },
    SpecialKey = { fg = colors.ui.text_muted },
    Conceal = { fg = colors.ui.text_muted },
    MatchParen = { bg = colors.editor.match_bg, bold = true },

    -- Floats and borders
    FloatBorder = { fg = colors.ui.border, bg = float_bg },
    FloatTitle = { fg = colors.ui.text, bg = float_bg, bold = true },
    FloatFooter = { fg = colors.ui.text_muted, bg = float_bg },

    -- QuickFix
    QuickFixLine = { bg = colors.editor.selection_bg },
    qfLineNr = { fg = colors.ui.text_muted },
    qfFileName = { fg = colors.syntax.func },
  }
end

return M
