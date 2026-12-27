local util = require("farout.util")

return function(c)
  local hl = {
    SnacksNormal = "NormalFloat",
    SnacksWinBar = "Title",
    SnacksBackdrop = { bg = c.black },
    SnacksDashboardHeader = { fg = c.orange },
    SnacksDashboardIcon = { fg = c.clay },
    SnacksDashboardDesc = { fg = c.sand },
    SnacksDashboardKey = { fg = c.tangerine },
    SnacksDashboardTitle = { fg = c.mauve, bold = true },
    SnacksDashboardFooter = { fg = c.comment, italic = true },
    SnacksDashboardSpecial = { fg = c.amber },
    SnacksIndent = { fg = c.overlay, nocombine = true },
    SnacksIndentScope = { fg = c.wine, nocombine = true },
    SnacksPicker = "NormalFloat",
    SnacksPickerBorder = "FloatBorder",
    SnacksPickerTitle = "FloatTitle",
    SnacksPickerMatch = { fg = c.tangerine, bold = true },
    SnacksPickerDir = { fg = c.comment },
    SnacksPickerPrompt = { fg = c.amber },
    SnacksPickerSelected = { fg = c.tangerine },
    SnacksInputNormal = "NormalFloat",
    SnacksInputBorder = { fg = c.orange, bg = c.bg_float },
    SnacksInputTitle = "FloatTitle",
    SnacksZenNormal = "Normal",
  }
  local levels = { Error = c.error, Warn = c.warn, Info = c.info, Debug = c.comment, Trace = c.mauve }
  for level, color in pairs(levels) do
    hl["SnacksNotifier" .. level] = { fg = c.fg, bg = c.bg }
    hl["SnacksNotifierBorder" .. level] = { fg = util.blend(color, c.base, 0.4), bg = c.bg }
    hl["SnacksNotifierIcon" .. level] = { fg = color }
    hl["SnacksNotifierTitle" .. level] = { fg = color, bold = true }
  end
  return hl
end
