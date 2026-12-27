local M = {}

local core = { "editor", "syntax", "treesitter", "lsp" }

---@param opts farout.Config
---@return table<string, string|table> highlights
---@return farout.Colors colors
function M.build(opts)
  local c = require("farout.colors").get(opts)
  local hl = {}

  local function add(module)
    for group, spec in pairs(require(module)(c, opts)) do
      hl[group] = spec
    end
  end

  for _, name in ipairs(core) do
    add("farout.groups." .. name)
  end

  local names = vim.tbl_keys(opts.plugins)
  table.sort(names)
  for _, name in ipairs(names) do
    if opts.plugins[name] then
      add("farout.groups.plugins." .. name)
    end
  end
  -- completion / outline kinds are shared across several categories
  add("farout.groups.kinds")

  opts.on_highlights(hl, c)
  return hl, c
end

return M
