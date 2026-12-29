local M = {}

local function rgb(hex)
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

M.rgb = rgb

--- Mix `fg` over `bg`. alpha 0 gives bg, 1 gives fg.
---@param fg string
---@param bg string
---@param alpha number
---@return string
function M.blend(fg, bg, alpha)
  local fr, fgr, fb = rgb(fg)
  local br, bgr, bb = rgb(bg)
  local function mix(a, b)
    return math.floor(math.min(math.max(alpha * a + (1 - alpha) * b, 0), 255) + 0.5)
  end
  return string.format("#%02x%02x%02x", mix(fr, br), mix(fgr, bgr), mix(fb, bb))
end

--- WCAG contrast ratio between two colors.
function M.contrast(a, b)
  local function lum(hex)
    local out = {}
    for i, v in ipairs({ rgb(hex) }) do
      v = v / 255
      out[i] = v <= 0.03928 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
    end
    return 0.2126 * out[1] + 0.7152 * out[2] + 0.0722 * out[3]
  end
  local x, y = lum(a), lum(b)
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05)
end

return M
