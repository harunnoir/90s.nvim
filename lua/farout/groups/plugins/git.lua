return function(c)
  local hl = {
    GitSignsCurrentLineBlame = { fg = c.muted, italic = true },
    GitSignsAddInline = "DiffText",
    GitSignsChangeInline = "DiffText",
    GitSignsDeleteInline = "DiffText",

    NeogitBranch = { fg = c.mauve, bold = true },
    NeogitRemote = { fg = c.clay, bold = true },
    NeogitSectionHeader = { fg = c.orange, bold = true },
    NeogitHunkHeader = { fg = c.subtle, bg = c.overlay },
    NeogitHunkHeaderHighlight = { fg = c.amber, bg = c.highlight },
    NeogitDiffContext = { bg = c.surface },
    NeogitDiffContextHighlight = { bg = c.overlay },
    NeogitDiffAdd = "DiffAdd",
    NeogitDiffAddHighlight = { fg = c.sand, bg = c.diff_add },
    NeogitDiffDelete = "DiffDelete",
    NeogitDiffDeleteHighlight = { fg = c.coral, bg = c.diff_delete },

    DiffviewFilePanelTitle = { fg = c.orange, bold = true },
    DiffviewFilePanelCounter = { fg = c.amber },
    DiffviewFilePanelFileName = { fg = c.fg },
    DiffviewStatusAdded = { fg = c.git_add },
    DiffviewStatusModified = { fg = c.git_change },
    DiffviewStatusDeleted = { fg = c.git_delete },
    DiffviewDiffDeleteDim = { fg = c.maroon },

    GitConflictCurrent = "DiffAdd",
    GitConflictIncoming = "DiffChange",
    GitConflictAncestor = "DiffText",

    OctoEditable = { bg = c.surface },
  }
  local kinds = { Add = c.git_add, Change = c.git_change, Delete = c.git_delete }
  for name, color in pairs(kinds) do
    hl["GitSigns" .. name] = { fg = color }
    hl["GitGutter" .. name] = { fg = color }
    hl["MiniDiffSign" .. name] = { fg = color }
  end
  return hl
end
