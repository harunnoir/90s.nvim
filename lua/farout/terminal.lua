local M = {}

--- The 16 ANSI colors, shared by :terminal and every terminal extra.
---@param c farout.Colors
function M.ansi(c)
  return {
    c.black, c.red, c.sage, c.amber, c.orange, c.wine, c.subtle, c.sand,
    c.highlight, c.coral, c.khaki, c.tangerine, c.clay, c.mauve, c.peach, c.cream,
  }
end

---@param c farout.Colors
function M.apply(c)
  for i, color in ipairs(M.ansi(c)) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
