-- One kind -> color table, fanned out to every plugin that shows symbol kinds.
local kinds = {
  Array = "@punctuation.bracket",
  Boolean = "@boolean",
  Class = "@type",
  Color = "Special",
  Constant = "@constant",
  Constructor = "@constructor",
  Enum = "@type",
  EnumMember = "@constant",
  Event = "Special",
  Field = "@variable.member",
  File = "Normal",
  Folder = "Directory",
  Function = "@function",
  Interface = "@lsp.type.interface",
  Key = "@variable.member",
  Keyword = "@keyword",
  Method = "@function.method",
  Module = "@module",
  Namespace = "@module",
  Null = "@constant.builtin",
  Number = "@number",
  Object = "@constant",
  Operator = "@operator",
  Package = "@module",
  Property = "@property",
  Reference = "@markup.link",
  Snippet = "Comment",
  String = "@string",
  Struct = "@type",
  Text = "@variable",
  TypeParameter = "@type.definition",
  Unit = "@type",
  Value = "@string",
  Variable = "@variable",
}

local patterns = {
  "AerialIcon%s",
  "Aerial%sIcon",
  "BlinkCmpKind%s",
  "CmpItemKind%s",
  "NavicIcons%s",
  "NoiceCompletionItemKind%s",
  "OutlineKind%s",
  "TroubleIcon%s",
  "DropBarKind%s",
  "DropBarIconKind%s",
  "LspSagaKind%s",
}

return function()
  local hl = {}
  for kind, link in pairs(kinds) do
    hl["LspKind" .. kind] = link
    for _, pattern in ipairs(patterns) do
      hl[pattern:format(kind)] = "LspKind" .. kind
    end
  end
  return hl
end
