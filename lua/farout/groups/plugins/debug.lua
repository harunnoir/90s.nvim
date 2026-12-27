local util = require("farout.util")

return function(c)
  return {
    debugPC = { bg = c.overlay },
    debugBreakpoint = { fg = c.coral },
    DapBreakpoint = { fg = c.coral },
    DapBreakpointCondition = { fg = c.amber },
    DapLogPoint = { fg = c.clay },
    DapStopped = { fg = c.tangerine },
    DapStoppedLine = { bg = util.blend(c.amber, c.base, 0.14) },
    DapUIScope = { fg = c.orange, bold = true },
    DapUIType = { fg = c.red },
    DapUIDecoration = { fg = c.wine },
    DapUIThread = { fg = c.sand },
    DapUIBreakpointsPath = { fg = c.clay },
    DapUIModifiedValue = { fg = c.tangerine, bold = true },
    NvimDapVirtualText = { fg = c.comment, italic = true },

    NeotestPassed = { fg = c.ok },
    NeotestFailed = { fg = c.error },
    NeotestRunning = { fg = c.amber },
    NeotestSkipped = { fg = c.subtle },
    NeotestFile = { fg = c.clay },
    NeotestDir = "Directory",
    NeotestNamespace = { fg = c.mauve },
    NeotestAdapterName = { fg = c.tangerine, bold = true },
    NeotestFocused = { bold = true, underline = true },
    NeotestIndent = { fg = c.highlight },

    OverseerPENDING = { fg = c.subtle },
    OverseerRUNNING = { fg = c.amber },
    OverseerSUCCESS = { fg = c.ok },
    OverseerFAILURE = { fg = c.error },
    CoverageCovered = { fg = c.ok },
    CoverageUncovered = { fg = c.error },
    CoveragePartial = { fg = c.amber },
  }
end
