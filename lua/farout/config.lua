---@class farout.Styles
---@field comments vim.api.keyset.highlight
---@field keywords vim.api.keyset.highlight
---@field functions vim.api.keyset.highlight
---@field variables vim.api.keyset.highlight
---@field sidebars "dark"|"normal"|"transparent"
---@field floats "dark"|"normal"|"transparent"

---@class farout.Config
local defaults = {
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  hide_inactive_statusline = false,
  lualine_bold = false,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    sidebars = "dark",
    floats = "dark",
  },
  -- filetypes that get the sidebar background; "terminal" also works
  sidebars = { "qf", "help" },
  -- every integration is on; turn a category off with e.g. { ai = false }
  plugins = {
    ai = true,
    completion = true,
    debug = true,
    editor = true,
    explorer = true,
    git = true,
    markdown = true,
    mini = true,
    motion = true,
    picker = true,
    snacks = true,
    ui = true,
  },
  ---@param colors farout.Colors
  on_colors = function(colors) end,
  ---@param highlights table<string, string|table>
  ---@param colors farout.Colors
  on_highlights = function(highlights, colors) end,
}

local M = {}

M.defaults = defaults
M.options = vim.deepcopy(defaults)

---@param opts? table
function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

return M
