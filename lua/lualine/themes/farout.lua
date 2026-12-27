local c = require("farout").palette()
local bold = require("farout.config").options.lualine_bold and "bold" or nil

local function mode(color)
  return {
    a = { fg = c.base, bg = color, gui = bold },
    b = { fg = color, bg = c.highlight },
    c = { fg = c.sand, bg = c.bg_statusline },
  }
end

return {
  normal = mode(c.orange),
  insert = mode(c.sage),
  visual = mode(c.mauve),
  replace = mode(c.coral),
  command = mode(c.amber),
  terminal = mode(c.clay),
  inactive = {
    a = { fg = c.orange, bg = c.bg_statusline },
    b = { fg = c.muted, bg = c.bg_statusline },
    c = { fg = c.muted, bg = c.bg_statusline },
  },
}
