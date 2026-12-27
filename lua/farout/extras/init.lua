-- Renders one config file per app from the farout palette.
-- Placeholders: ${name} "#rrggbb", ${name_} "rrggbb", ${name_r|_g|_b} 0..1
local util = require("farout.util")

local M = {}

M.names = {
  "alacritty", "bat", "btop", "delta", "dunst", "fish", "foot", "fzf", "ghostty", "gitui", "helix",
  "i3status_rust", "iterm", "kitty", "lazygit", "mako", "prism", "rio", "sway", "terminator", "tilix",
  "tmux", "wezterm", "windows_terminal", "xfceterm", "xresources", "yazi", "zathura", "zellij",
}

local function variables()
  local c = require("farout.colors").get(require("farout.config").defaults)
  for i, color in ipairs(require("farout.terminal").ansi(c)) do
    c["ansi" .. (i - 1)] = color
  end
  return c
end

---@return string
function M.render(name)
  local extra = require("farout.extras." .. name)
  local c = variables()
  return (
    extra.template:gsub("%${([%w_]+)}", function(key)
      if c[key] then
        return c[key]
      end
      local base, suffix = key:match("^(.+)_([rgb]?)$")
      local color = assert(base and c[base], name .. ": unknown color " .. key)
      if suffix == "" then
        return color:sub(2)
      end
      local r, g, b = util.rgb(color)
      return string.format("%.6f", ({ r = r, g = g, b = b })[suffix] / 255)
    end)
  )
end

---@param dir? string output directory, defaults to ./extras
function M.build(dir)
  dir = dir or "extras"
  for _, name in ipairs(M.names) do
    local path = dir .. "/" .. require("farout.extras." .. name).path
    vim.fn.mkdir(vim.fs.dirname(path), "p")
    local file = assert(io.open(path, "w"))
    file:write(M.render(name))
    file:close()
  end
  return #M.names
end

return M
