local util = require("farout.util")

return function(c)
  local hl = {
    IblIndent = { fg = c.overlay, nocombine = true },
    IblScope = { fg = c.muted, nocombine = true },
    HlChunk = { fg = c.muted },

    TreesitterContext = { bg = c.overlay },
    TreesitterContextLineNumber = { fg = c.subtle, bg = c.overlay },
    TreesitterContextBottom = { underline = true, sp = c.highlight },

    IlluminatedWordText = "LspReferenceText",
    IlluminatedWordRead = "LspReferenceRead",
    IlluminatedWordWrite = "LspReferenceWrite",

    UfoFoldedBg = { bg = c.overlay },
    UfoFoldedEllipsis = { fg = c.comment },

    YankyPut = "IncSearch",
    YankyYanked = "Search",
    Hlargs = { fg = c.amber },
    HlSearchLens = { fg = c.comment },
    HlSearchLensNear = { fg = c.tangerine, bg = c.overlay },

    ScrollbarHandle = { bg = c.highlight },
    SatelliteBar = { bg = c.highlight },

    VM_Extend = { bg = c.selection },
    VM_Cursor = { fg = c.base, bg = c.mauve },
    VM_Mono = { fg = c.base, bg = c.tangerine },
    MultiCursorCursor = "VM_Cursor",
    MultiCursorVisual = "VM_Extend",
  }
  for name, color in pairs({ Error = c.error, Warn = c.warn, Info = c.info, Hint = c.hint }) do
    hl["TodoFg" .. name] = { fg = color }
  end
  -- rainbow-delimiters and legacy ts-rainbow
  local names = { "Red", "Yellow", "Blue", "Orange", "Green", "Violet", "Cyan" }
  local colors = { c.coral, c.amber, c.orange, c.tangerine, c.sage, c.mauve, c.clay }
  for i, name in ipairs(names) do
    hl["RainbowDelimiter" .. name] = { fg = colors[i] }
    hl["TSRainbow" .. name:lower()] = { fg = colors[i] }
  end
  for i, color in ipairs(c.rainbow) do
    hl["RainbowIndent" .. i] = { fg = util.blend(color, c.base, 0.3), nocombine = true }
  end
  return hl
end
