return function(c)
  local hl = {
    MiniCompletionActiveParameter = "LspSignatureActiveParameter",
    MiniCursorword = { underline = true },
    MiniCursorwordCurrent = { underline = true },
    MiniDepsTitle = "Title",
    MiniIndentscopeSymbol = { fg = c.wine, nocombine = true },
    MiniJump = { fg = c.base, bg = c.tangerine },
    MiniJump2dSpot = { fg = c.tangerine, bold = true, nocombine = true },
    MiniClueBorder = "FloatBorder",
    MiniClueNextKey = { fg = c.tangerine },
    MiniClueDescGroup = { fg = c.orange },
    MiniFilesBorder = "FloatBorder",
    MiniFilesBorderModified = { fg = c.amber, bg = c.bg_float },
    MiniFilesTitle = "FloatTitle",
    MiniFilesTitleFocused = { fg = c.tangerine, bg = c.bg_float, bold = true },
    MiniMapSymbolCount = { fg = c.amber },
    MiniMapSymbolLine = { fg = c.orange },
    MiniPickNormal = "NormalFloat",
    MiniPickBorder = "FloatBorder",
    MiniPickPrompt = { fg = c.amber, bg = c.bg_float },
    MiniPickMatchCurrent = "PmenuSel",
    MiniPickMatchRanges = { fg = c.tangerine, bold = true },
    MiniStarterHeader = { fg = c.orange },
    MiniStarterSection = { fg = c.mauve, bold = true },
    MiniStarterFooter = { fg = c.comment, italic = true },
    MiniStarterItemPrefix = { fg = c.tangerine },
    MiniStarterQuery = { fg = c.amber },
    MiniStatuslineModeNormal = { fg = c.base, bg = c.orange, bold = true },
    MiniStatuslineModeInsert = { fg = c.base, bg = c.sage, bold = true },
    MiniStatuslineModeVisual = { fg = c.base, bg = c.mauve, bold = true },
    MiniStatuslineModeReplace = { fg = c.base, bg = c.coral, bold = true },
    MiniStatuslineModeCommand = { fg = c.base, bg = c.amber, bold = true },
    MiniStatuslineModeOther = { fg = c.base, bg = c.clay, bold = true },
    MiniStatuslineDevinfo = { fg = c.sand, bg = c.highlight },
    MiniStatuslineFileinfo = "MiniStatuslineDevinfo",
    MiniStatuslineFilename = { fg = c.subtle, bg = c.surface },
    MiniStatuslineInactive = "StatusLineNC",
    MiniSurround = "IncSearch",
    MiniTablineCurrent = { fg = c.fg, bg = c.highlight, bold = true },
    MiniTablineVisible = { fg = c.sand, bg = c.surface },
    MiniTablineHidden = { fg = c.muted, bg = c.surface },
    MiniTablineFill = { bg = c.black },
    MiniTablineModifiedCurrent = { fg = c.amber, bg = c.highlight, bold = true },
    MiniTablineModifiedVisible = { fg = c.amber, bg = c.surface },
    MiniTablineModifiedHidden = { fg = c.khaki, bg = c.surface },
    MiniTestPass = { fg = c.ok, bold = true },
    MiniTestFail = { fg = c.error, bold = true },
    MiniTrailspace = { bg = c.red },
  }
  local icons = {
    Azure = c.clay,
    Blue = c.peach,
    Cyan = c.sand,
    Green = c.sage,
    Grey = c.subtle,
    Orange = c.orange,
    Purple = c.mauve,
    Red = c.coral,
    Yellow = c.amber,
  }
  for name, color in pairs(icons) do
    hl["MiniIcons" .. name] = { fg = color }
  end
  for name, color in pairs({ Fixme = c.error, Hack = c.warn, Todo = c.info, Note = c.hint }) do
    hl["MiniHipatterns" .. name] = { fg = c.base, bg = color, bold = true }
  end
  return hl
end
