return function(c)
  return {
    TelescopeNormal = "NormalFloat",
    TelescopeBorder = "FloatBorder",
    TelescopeTitle = "FloatTitle",
    TelescopePromptNormal = "NormalFloat",
    TelescopePromptBorder = { fg = c.orange, bg = c.bg_float },
    TelescopePromptTitle = { fg = c.base, bg = c.orange, bold = true },
    TelescopePromptPrefix = { fg = c.tangerine },
    TelescopeSelection = "PmenuSel",
    TelescopeSelectionCaret = { fg = c.tangerine, bg = c.selection },
    TelescopeMatching = { fg = c.tangerine, bold = true },
    TelescopeResultsComment = { fg = c.comment },

    FzfLuaNormal = "NormalFloat",
    FzfLuaBorder = "FloatBorder",
    FzfLuaTitle = "FloatTitle",
    FzfLuaCursorLine = "PmenuSel",
    FzfLuaHeaderBind = { fg = c.tangerine },
    FzfLuaHeaderText = { fg = c.subtle },
    FzfLuaPathColNr = { fg = c.subtle },
    FzfLuaPathLineNr = { fg = c.khaki },
    FzfLuaLivePrompt = { fg = c.amber },
    FzfLuaFzfMatch = "TelescopeMatching",

    GrugFarHelpHeader = { fg = c.subtle },
    GrugFarInputLabel = { fg = c.orange, bold = true },
    GrugFarResultsMatch = "Search",
    GrugFarResultsPath = { fg = c.clay, underline = true },
    GrugFarResultsLineNo = "LineNr",
  }
end
