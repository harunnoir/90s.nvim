local util = require("farout.util")

return function(c)
  local hl = {
    RenderMarkdownCode = { bg = c.surface },
    RenderMarkdownCodeInline = { fg = c.amber, bg = c.overlay },
    RenderMarkdownBullet = { fg = c.orange },
    RenderMarkdownDash = { fg = c.highlight },
    RenderMarkdownQuote = { fg = c.subtle },
    RenderMarkdownTableHead = { fg = c.orange },
    RenderMarkdownTableRow = { fg = c.subtle },
    RenderMarkdownLink = { fg = c.clay },
    RenderMarkdownChecked = { fg = c.ok },
    RenderMarkdownUnchecked = { fg = c.subtle },
    MarkviewCode = "RenderMarkdownCode",
    MarkviewInlineCode = "RenderMarkdownCodeInline",
    ObsidianTodo = { fg = c.amber, bold = true },
    ObsidianDone = { fg = c.ok, bold = true },
    ObsidianRefText = { fg = c.clay, underline = true },
    ObsidianTag = { fg = c.mauve, italic = true },
    Headline = "Headline1",
    CodeBlock = "RenderMarkdownCode",
    Dash = "RenderMarkdownDash",
  }
  for i, color in ipairs(c.rainbow) do
    local bg = util.blend(color, c.base, 0.10)
    hl["RenderMarkdownH" .. i] = { fg = color, bold = true }
    hl["RenderMarkdownH" .. i .. "Bg"] = { bg = bg }
    hl["MarkviewHeading" .. i] = { fg = color, bg = bg, bold = true }
    hl["Headline" .. i] = { bg = bg }
  end
  return hl
end
