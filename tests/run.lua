-- Run with: make test   (nvim --headless -u NONE -l tests/run.lua)
vim.opt.runtimepath:prepend(".")

local farout = require("farout")
local theme = require("farout.theme")
local config = require("farout.config")
local util = require("farout.util")

local function check(opts)
  config.setup(opts)
  farout.load()
  local hl, c = theme.build(config.options)
  for group, spec in pairs(hl) do
    if type(spec) == "string" then
      assert(hl[spec], group .. " links to missing group " .. spec)
    else
      for _, key in ipairs({ "fg", "bg", "sp" }) do
        local v = spec[key]
        assert(v == nil or v == "NONE" or v:match("^#%x%x%x%x%x%x$"), group .. "." .. key .. " is invalid")
      end
    end
  end
  return hl, c
end

local hl, c = check({})
check({ transparent = true, dim_inactive = true, hide_inactive_statusline = true })
check({ styles = { floats = "transparent", sidebars = "normal" } })

assert(hl.Visual.bg ~= hl.CursorLine.bg, "selection must differ from cursor line")
for _, name in ipairs({ "fg", "comment", "orange", "amber", "sage", "mauve", "rose" }) do
  assert(util.contrast(c[name], c.base) >= 3.4, name .. " is too dim")
end

config.setup({})
local extras = require("farout.extras")
for _, name in ipairs(extras.names) do
  assert(not extras.render(name):find("${", 1, true), name .. " has an unfilled placeholder")
end

for _, module in ipairs({ "lualine.themes.farout", "lightline.colorscheme.farout" }) do
  assert(require(module).normal, module)
end

print("farout: all checks passed")
