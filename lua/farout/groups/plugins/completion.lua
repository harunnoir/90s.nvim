return function(c)
  return {
    -- nvim-cmp
    CmpItemAbbr = { fg = c.fg },
    CmpItemAbbrDeprecated = { fg = c.muted, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.tangerine, bold = true },
    CmpItemAbbrMatchFuzzy = "CmpItemAbbrMatch",
    CmpItemMenu = { fg = c.comment },
    CmpGhostText = { fg = c.muted },
    CmpDocumentation = "NormalFloat",
    CmpDocumentationBorder = "FloatBorder",
    -- blink.cmp
    BlinkCmpMenu = "Pmenu",
    BlinkCmpMenuBorder = "PmenuBorder",
    BlinkCmpMenuSelection = "PmenuSel",
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelMatch = "CmpItemAbbrMatch",
    BlinkCmpLabelDeprecated = "CmpItemAbbrDeprecated",
    BlinkCmpLabelDescription = { fg = c.comment },
    BlinkCmpLabelDetail = { fg = c.comment },
    BlinkCmpDoc = "NormalFloat",
    BlinkCmpDocBorder = "FloatBorder",
    BlinkCmpGhostText = "CmpGhostText",
    BlinkCmpSignatureHelp = "NormalFloat",
    BlinkCmpSignatureHelpBorder = "FloatBorder",
    BlinkCmpSignatureHelpActiveParameter = "LspSignatureActiveParameter",
  }
end
