local util = require("farout.util")

local M = {}

---@param opts? farout.Config
---@return farout.Colors
function M.get(opts)
  opts = opts or require("farout.config").options
  ---@class farout.Colors: farout.Palette
  local c = vim.deepcopy(require("farout.palette"))

  c.bg = opts.transparent and c.none or c.base

  local function panel(style)
    if style == "transparent" or opts.transparent and style == "normal" then
      return c.none
    end
    return style == "dark" and c.surface or c.base
  end
  c.bg_float = panel(opts.styles.floats)
  c.bg_sidebar = panel(opts.styles.sidebars)
  c.bg_popup = c.surface
  c.bg_statusline = c.surface
  c.border = c.black
  c.border_float = c.wine

  c.error = c.coral
  c.warn = c.amber
  c.info = c.khaki
  c.hint = c.clay
  c.ok = c.sand

  c.git_add = c.khaki
  c.git_change = c.mauve
  c.git_delete = c.red

  c.diff_add = util.blend(c.khaki, c.base, 0.18)
  c.diff_change = util.blend(c.wine, c.base, 0.20)
  c.diff_delete = util.blend(c.red, c.base, 0.20)
  c.diff_text = util.blend(c.orange, c.base, 0.32)

  c.rainbow = { c.orange, c.amber, c.sand, c.clay, c.mauve, c.rose }

  opts.on_colors(c)
  return c
end

return M
