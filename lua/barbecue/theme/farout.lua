local c = require("farout").palette()

local theme = {
  normal = { fg = c.sand, bg = c.bg },
  ellipsis = { fg = c.muted },
  separator = { fg = c.muted },
  modified = { fg = c.amber },
  dirname = { fg = c.subtle },
  basename = { bold = true },
  context = { fg = c.sand },
}
for _, kind in ipairs({
  "file", "module", "namespace", "package", "class", "method", "property", "field", "constructor", "enum",
  "interface", "function", "variable", "constant", "string", "number", "boolean", "array", "object", "key",
  "null", "enum_member", "struct", "event", "operator", "type_parameter",
}) do
  local name = kind:gsub("^%l", string.upper):gsub("_(%l)", string.upper)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = "LspKind" .. name, link = false })
  theme["context_" .. kind] = ok and hl.fg and { fg = string.format("#%06x", hl.fg) } or { fg = c.sand }
end
return theme
