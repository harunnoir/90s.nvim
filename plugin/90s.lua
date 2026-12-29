if vim.g.loaded_90s then
  return
end
vim.g.loaded_90s = true

local subcommands = {
  palette = function()
    require("90s.preview").open()
  end,
  transparency = function()
    require("90s").toggle_transparency()
  end,
  extras = function(arg)
    local dir = arg and vim.fn.expand(arg) or (vim.fn.stdpath("data") .. "/90s-extras")
    local count = require("90s.extras").build(dir)
    vim.notify(("90s: wrote %d extras to %s"):format(count, dir))
  end,
}

vim.api.nvim_create_user_command("Nineties", function(cmd)
  local run = subcommands[cmd.fargs[1] or "palette"]
  if not run then
    return vim.notify("90s: unknown subcommand " .. cmd.fargs[1], vim.log.levels.ERROR)
  end
  run(cmd.fargs[2])
end, {
  nargs = "*",
  desc = "90s: palette, transparency, extras [dir]",
  complete = function(lead, line)
    if #vim.split(line, "%s+") > 2 then
      return {}
    end
    return vim.tbl_filter(function(name)
      return name:find(lead, 1, true) == 1
    end, vim.tbl_keys(subcommands))
  end,
})
