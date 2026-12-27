local config = require("farout.config")

local M = {}

M.setup = config.setup

--- Colors after `on_colors`, for statuslines and your own highlights.
function M.palette()
  return require("farout.colors").get()
end

---@param opts? table merged over the current options
function M.load(opts)
  if opts then
    config.options = vim.tbl_deep_extend("force", config.options, opts)
  end
  local highlights, colors = require("farout.theme").build(config.options)

  if vim.g.colors_name then
    vim.cmd("highlight clear")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "farout"

  for group, spec in pairs(highlights) do
    if type(spec) == "string" then
      spec = { link = spec }
    end
    vim.api.nvim_set_hl(0, group, spec)
  end

  if config.options.terminal_colors then
    require("farout.terminal").apply(colors)
  end
  require("farout.autocmds").setup(config.options, highlights)
end

function M.toggle_transparency()
  M.load({ transparent = not config.options.transparent })
end

return M
