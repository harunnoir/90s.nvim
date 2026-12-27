local util = require("farout.util")

return function(c)
  local hl = {
    WhichKey = { fg = c.tangerine },
    WhichKeyGroup = { fg = c.orange },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeparator = { fg = c.muted },
    WhichKeyNormal = "NormalFloat",
    WhichKeyBorder = "FloatBorder",
    WhichKeyTitle = "FloatTitle",

    NoiceCmdlinePopup = "NormalFloat",
    NoiceCmdlinePopupBorder = "FloatBorder",
    NoiceCmdlinePopupTitle = "FloatTitle",
    NoiceCmdlineIcon = { fg = c.orange },
    NoiceCmdlinePopupBorderSearch = { fg = c.amber, bg = c.bg_float },
    NoiceCmdlineIconSearch = { fg = c.amber },
    NoiceMini = { fg = c.sand, bg = c.surface },

    NotifyBackground = { bg = c.base },

    FidgetTitle = { fg = c.orange, bold = true },
    FidgetTask = { fg = c.comment },

    LazyNormal = "NormalFloat",
    LazyH1 = { fg = c.base, bg = c.orange, bold = true },
    LazyButton = { fg = c.sand, bg = c.overlay },
    LazyButtonActive = { fg = c.base, bg = c.amber, bold = true },
    LazyProgressDone = { fg = c.orange },
    LazyProgressTodo = { fg = c.highlight },
    LazySpecial = { fg = c.clay },

    MasonNormal = "NormalFloat",
    MasonHeader = { fg = c.base, bg = c.orange, bold = true },
    MasonHeaderSecondary = { fg = c.base, bg = c.clay, bold = true },
    MasonHighlight = { fg = c.clay },
    MasonHighlightBlock = { fg = c.base, bg = c.clay },
    MasonHighlightBlockBold = { fg = c.base, bg = c.amber, bold = true },
    MasonMuted = { fg = c.comment },
    MasonMutedBlock = { fg = c.sand, bg = c.overlay },

    DashboardHeader = { fg = c.orange },
    DashboardIcon = { fg = c.clay },
    DashboardDesc = { fg = c.sand },
    DashboardKey = { fg = c.tangerine },
    DashboardFooter = { fg = c.comment, italic = true },
    AlphaHeader = "DashboardHeader",
    AlphaButtons = "DashboardDesc",
    AlphaShortcut = "DashboardKey",
    AlphaFooter = "DashboardFooter",

    TroubleNormal = "NormalSB",
    TroubleNormalNC = "NormalSB",
    TroubleText = { fg = c.sand },
    TroubleCount = { fg = c.amber, bg = c.overlay },

    BqfPreviewBorder = "FloatBorder",
    QuickerBorder = { fg = c.overlay },
    GlancePreviewNormal = { bg = c.surface },
    GlancePreviewMatch = "Search",
    GlanceListNormal = "NormalSB",
    SagaBorder = "FloatBorder",
    SagaNormal = "NormalFloat",
    InclineNormal = { fg = c.amber, bg = c.overlay },
    InclineNormalNC = { fg = c.muted, bg = c.surface },
    ZenBg = { fg = c.fg, bg = c.base },
    ToggleTermBorder = "FloatBorder",

    BarbecueNormal = { fg = c.subtle },
    DropBarMenuCurrentContext = "PmenuSel",
    AerialLine = "PmenuSel",
    OutlineCurrent = "PmenuSel",
    NavicText = { fg = c.sand },
    NavicSeparator = { fg = c.muted },

    -- bufferline.nvim (the rest is derived from core groups)
    BufferLineIndicatorSelected = { fg = c.tangerine },
    BufferLineFill = { bg = c.black },
  }

  local levels = { ERROR = c.error, WARN = c.warn, INFO = c.info, DEBUG = c.comment, TRACE = c.mauve }
  for level, color in pairs(levels) do
    hl["Notify" .. level .. "Border"] = { fg = util.blend(color, c.base, 0.4), bg = c.bg }
    hl["Notify" .. level .. "Icon"] = { fg = color }
    hl["Notify" .. level .. "Title"] = { fg = color, bold = true }
    hl["Notify" .. level .. "Body"] = { fg = c.fg, bg = c.bg }
  end

  -- barbar.nvim
  local states = {
    Current = { c.fg, c.highlight },
    Visible = { c.sand, c.surface },
    Alternate = { c.sand, c.overlay },
    Inactive = { c.muted, c.surface },
  }
  for state, pair in pairs(states) do
    local fg, bg = pair[1], pair[2]
    hl["Buffer" .. state] = { fg = fg, bg = bg }
    hl["Buffer" .. state .. "Index"] = { fg = c.subtle, bg = bg }
    hl["Buffer" .. state .. "Mod"] = { fg = c.amber, bg = bg }
    hl["Buffer" .. state .. "Sign"] = { fg = c.orange, bg = bg }
    hl["Buffer" .. state .. "Target"] = { fg = c.coral, bg = bg, bold = true }
  end
  hl.BufferTabpageFill = { bg = c.black }
  return hl
end
