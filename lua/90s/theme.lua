local M = {}

local core = { "editor", "syntax", "treesitter", "lsp" }

---@param opts 90s.Config
---@return table<string, string|table> highlights
---@return 90s.Colors colors
function M.build(opts)
  local c = require("90s.colors").get(opts)
  local hl = {}

  local function add(module)
    for group, spec in pairs(require(module)(c, opts)) do
      hl[group] = spec
    end
  end

  for _, name in ipairs(core) do
    add("90s.groups." .. name)
  end

  local names = vim.tbl_keys(opts.plugins)
  table.sort(names)
  for _, name in ipairs(names) do
    if opts.plugins[name] then
      add("90s.groups.plugins." .. name)
    end
  end
  -- completion / outline kinds are shared across several categories
  add("90s.groups.kinds")

  opts.on_highlights(hl, c)
  return hl, c
end

return M
