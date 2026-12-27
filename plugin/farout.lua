if vim.g.loaded_farout then
  return
end
vim.g.loaded_farout = true

local subcommands = {
  palette = function()
    require("farout.preview").open()
  end,
  transparency = function()
    require("farout").toggle_transparency()
  end,
  extras = function(arg)
    local dir = arg and vim.fn.expand(arg) or (vim.fn.stdpath("data") .. "/farout-extras")
    local count = require("farout.extras").build(dir)
    vim.notify(("farout: wrote %d extras to %s"):format(count, dir))
  end,
}

vim.api.nvim_create_user_command("Farout", function(cmd)
  local run = subcommands[cmd.fargs[1] or "palette"]
  if not run then
    return vim.notify("farout: unknown subcommand " .. cmd.fargs[1], vim.log.levels.ERROR)
  end
  run(cmd.fargs[2])
end, {
  nargs = "*",
  desc = "farout: palette, transparency, extras [dir]",
  complete = function(lead, line)
    if #vim.split(line, "%s+") > 2 then
      return {}
    end
    return vim.tbl_filter(function(name)
      return name:find(lead, 1, true) == 1
    end, vim.tbl_keys(subcommands))
  end,
})
