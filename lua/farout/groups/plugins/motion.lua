return function(c)
  return {
    FlashBackdrop = { fg = c.muted },
    FlashLabel = { fg = c.base, bg = c.tangerine, bold = true },
    FlashMatch = { fg = c.cream, bg = c.wine },
    FlashCurrent = { fg = c.base, bg = c.amber },
    HopNextKey = { fg = c.tangerine, bold = true },
    HopNextKey1 = { fg = c.amber, bold = true },
    HopNextKey2 = { fg = c.orange },
    HopUnmatched = { fg = c.muted },
    LeapBackdrop = { fg = c.muted },
    LeapLabel = "FlashLabel",
    LeapMatch = "FlashMatch",
    Sneak = "FlashMatch",
    SneakScope = "Visual",
    HarpoonBorder = "FloatBorder",
    HarpoonWindow = "NormalFloat",
    HarpoonTitle = "FloatTitle",
  }
end
