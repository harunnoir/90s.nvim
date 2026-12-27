-- :Farout palette, a floating window of swatches. <CR>/y yanks the hex, q closes.
local M = {}

function M.open()
  local c = require("farout").palette()
  local names = vim.tbl_keys(require("farout.palette"))
  names = vim.tbl_filter(function(name)
    return name ~= "none"
  end, names)
  table.sort(names)

  local buf = vim.api.nvim_create_buf(false, true)
  local lines = {}
  for i, name in ipairs(names) do
    lines[i] = ("        %-12s %s "):format(name, c[name])
  end
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

  local ns = vim.api.nvim_create_namespace("farout_preview")
  for i, name in ipairs(names) do
    vim.api.nvim_set_hl(0, "FaroutSwatch_" .. name, { bg = c[name] })
    vim.api.nvim_buf_set_extmark(buf, ns, i - 1, 1, { end_col = 7, hl_group = "FaroutSwatch_" .. name })
  end
  vim.bo[buf].modifiable = false
  vim.bo[buf].bufhidden = "wipe"

  local height = math.min(#lines, vim.o.lines - 4)
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = 32,
    height = height,
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - 32) / 2),
    style = "minimal",
    border = "rounded",
    title = " farout ",
    title_pos = "center",
  })

  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = buf })
  for _, key in ipairs({ "<cr>", "y" }) do
    vim.keymap.set("n", key, function()
      local hex = vim.api.nvim_get_current_line():match("#%x+")
      if hex then
        vim.fn.setreg(vim.v.register, hex)
        vim.notify("farout: yanked " .. hex)
      end
    end, { buffer = buf })
  end
end

return M
