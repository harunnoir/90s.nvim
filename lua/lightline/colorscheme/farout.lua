local c = require("farout").palette()

local function mode(color)
  return { left = { { c.base, color }, { color, c.highlight } }, right = { { c.base, color }, { color, c.highlight } } }
end

local theme = {
  normal = mode(c.orange),
  insert = mode(c.sage),
  visual = mode(c.mauve),
  replace = mode(c.coral),
  inactive = {
    left = { { c.muted, c.surface }, { c.muted, c.surface } },
    middle = { { c.muted, c.surface } },
    right = { { c.muted, c.surface }, { c.muted, c.surface } },
  },
  tabline = {
    left = { { c.subtle, c.overlay } },
    middle = { { c.muted, c.black } },
    right = { { c.subtle, c.overlay } },
    tabsel = { { c.base, c.orange } },
  },
}
theme.normal.middle = { { c.sand, c.surface } }
theme.normal.error = { { c.base, c.error } }
theme.normal.warning = { { c.base, c.warn } }
return theme
