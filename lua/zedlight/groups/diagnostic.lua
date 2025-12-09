local M = {}

---@param colors ColorScheme
---@param config ZedLightConfig
---@return table
function M.setup(colors, config)
  return {
    -- Diagnostics
    DiagnosticError = { fg = colors.status.error },
    DiagnosticWarn = { fg = colors.status.warning },
    DiagnosticInfo = { fg = colors.status.info },
    DiagnosticHint = { fg = colors.status.hint },
    DiagnosticOk = { fg = colors.status.success },

    DiagnosticUnderlineError = { sp = colors.status.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = colors.status.warning, undercurl = true },
    DiagnosticUnderlineInfo = { sp = colors.status.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = colors.status.hint, undercurl = true },
    DiagnosticUnderlineOk = { sp = colors.status.success, undercurl = true },

    DiagnosticVirtualTextError = { fg = colors.status.error, bg = colors.none },
    DiagnosticVirtualTextWarn = { fg = colors.status.warning, bg = colors.none },
    DiagnosticVirtualTextInfo = { fg = colors.status.info, bg = colors.none },
    DiagnosticVirtualTextHint = { fg = colors.status.hint, bg = colors.none },

    DiagnosticSignError = { fg = colors.status.error },
    DiagnosticSignWarn = { fg = colors.status.warning },
    DiagnosticSignInfo = { fg = colors.status.info },
    DiagnosticSignHint = { fg = colors.status.hint },

    -- LSP references
    LspReferenceText = { bg = colors.editor.selection_bg },
    LspReferenceRead = { link = "LspReferenceText" },
    LspReferenceWrite = { link = "LspReferenceText" },

    -- LSP code lens
    LspCodeLens = { fg = colors.ui.text_muted, italic = true },
    LspCodeLensSeparator = { fg = colors.ui.border },

    -- LSP signature
    LspSignatureActiveParameter = { fg = colors.syntax.func, bold = true },

    -- Inlay hints
    LspInlayHint = { fg = colors.ui.text_muted, bg = colors.none },
  }
end

return M
