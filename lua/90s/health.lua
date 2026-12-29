local M = {}

function M.check()
  local health = vim.health
  health.start("90s")
  if vim.fn.has("nvim-0.10") == 1 then
    health.ok("Neovim 0.10 or newer")
  else
    health.error("90s needs Neovim 0.10 or newer")
  end
  if vim.o.termguicolors then
    health.ok("termguicolors is on")
  else
    health.warn("termguicolors is off", { "Load the colorscheme or set vim.o.termguicolors = true" })
  end
  if vim.g.colors_name == "90s" then
    health.ok("90s is the active colorscheme")
  else
    health.info("90s is not the active colorscheme")
  end
  if vim.env.TMUX then
    health.info("Inside tmux: enable RGB and undercurl with terminal-features ',*:RGB:usstyle'")
  end
end

return M
