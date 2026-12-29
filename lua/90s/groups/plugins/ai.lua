return function(c)
  return {
    CopilotSuggestion = { fg = c.muted, italic = true },
    CopilotAnnotation = "CopilotSuggestion",
    SupermavenSuggestion = "CopilotSuggestion",
    CodeiumSuggestion = "CopilotSuggestion",
    CmpItemKindCopilot = { fg = c.clay },
    CmpItemKindSupermaven = { fg = c.clay },
    CmpItemKindCodeium = { fg = c.clay },
    BlinkCmpKindCopilot = { fg = c.clay },
    -- avante.nvim
    AvanteTitle = { fg = c.base, bg = c.orange, bold = true },
    AvanteReversedTitle = { fg = c.orange },
    AvanteSubtitle = { fg = c.base, bg = c.clay },
    AvanteReversedSubtitle = { fg = c.clay },
    AvanteThirdTitle = { fg = c.sand, bg = c.highlight },
    AvanteReversedThirdTitle = { fg = c.highlight },
    AvanteConflictCurrent = "DiffDelete",
    AvanteConflictIncoming = "DiffAdd",
    -- codecompanion.nvim
    CodeCompanionChatHeader = { fg = c.orange, bold = true },
    CodeCompanionChatSeparator = { fg = c.overlay },
    CodeCompanionChatTokens = { fg = c.comment },
    CodeCompanionVirtualText = { fg = c.comment, italic = true },
  }
end
