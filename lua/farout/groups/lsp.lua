local util = require("farout.util")

return function(c, _)
  local hl = {
    LspReferenceText = { bg = c.highlight },
    LspReferenceRead = "LspReferenceText",
    LspReferenceWrite = { bg = c.highlight, underline = true, sp = c.orange },
    LspReferenceTarget = "LspReferenceText",
    LspSignatureActiveParameter = { bg = c.selection, bold = true },
    LspCodeLens = { fg = c.comment },
    LspCodeLensSeparator = { fg = c.muted },
    LspInlayHint = { fg = c.comment, bg = c.surface },
    LspInfoBorder = "FloatBorder",
    SnippetTabstop = { bg = c.overlay },
    SnippetTabstopActive = { bg = c.selection },

    DiagnosticUnnecessary = { fg = c.comment, undercurl = true, sp = c.muted },
    DiagnosticDeprecated = { strikethrough = true, sp = c.subtle },

    ["@lsp.type.comment"] = {}, -- keep TODO highlights from treesitter
    ["@lsp.type.boolean"] = "@boolean",
    ["@lsp.type.builtinType"] = "@type.builtin",
    ["@lsp.type.class"] = "@type",
    ["@lsp.type.decorator"] = "@attribute",
    ["@lsp.type.enum"] = "@type",
    ["@lsp.type.enumMember"] = "@constant",
    ["@lsp.type.escapeSequence"] = "@string.escape",
    ["@lsp.type.formatSpecifier"] = "@punctuation.special",
    ["@lsp.type.interface"] = { fg = c.peach },
    ["@lsp.type.keyword"] = "@keyword",
    ["@lsp.type.lifetime"] = "@keyword.modifier",
    ["@lsp.type.namespace"] = "@module",
    ["@lsp.type.number"] = "@number",
    ["@lsp.type.operator"] = "@operator",
    ["@lsp.type.parameter"] = "@variable.parameter",
    ["@lsp.type.property"] = "@property",
    ["@lsp.type.selfKeyword"] = "@variable.builtin",
    ["@lsp.type.selfTypeKeyword"] = "@variable.builtin",
    ["@lsp.type.string"] = "@string",
    ["@lsp.type.struct"] = "@type",
    ["@lsp.type.typeAlias"] = "@type.definition",
    ["@lsp.type.typeParameter"] = "@type.definition",
    ["@lsp.type.unresolvedReference"] = { undercurl = true, sp = c.error },
    ["@lsp.type.variable"] = {}, -- let treesitter decide
    ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
    ["@lsp.typemod.method.defaultLibrary"] = "@function.builtin",
    ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
    ["@lsp.typemod.type.defaultLibrary"] = "@type.builtin",
    ["@lsp.typemod.keyword.async"] = "@keyword.coroutine",
    ["@lsp.typemod.variable.readonly"] = "@constant",
  }

  local severities = { Error = c.error, Warn = c.warn, Info = c.info, Hint = c.hint, Ok = c.ok }
  for name, color in pairs(severities) do
    hl["Diagnostic" .. name] = { fg = color }
    hl["DiagnosticSign" .. name] = { fg = color }
    hl["DiagnosticFloating" .. name] = { fg = color }
    hl["DiagnosticVirtualText" .. name] = { fg = color, bg = util.blend(color, c.base, 0.10) }
    hl["DiagnosticVirtualLines" .. name] = "DiagnosticVirtualText" .. name
    hl["DiagnosticUnderline" .. name] = { undercurl = true, sp = color }
  end
  return hl
end
