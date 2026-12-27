local M = {}

local SIDEBAR = "Normal:NormalSB,SignColumn:SignColumnSB"

local function mark_sidebar()
  local current = vim.wo.winhighlight
  if current:find("Normal:NormalSB", 1, true) then
    return
  end
  vim.wo.winhighlight = current == "" and SIDEBAR or (current .. "," .. SIDEBAR)
end

---@param opts farout.Config
---@param highlights table<string, string|table>
function M.setup(opts, highlights)
  local group = vim.api.nvim_create_augroup("farout", { clear = true })

  vim.api.nvim_create_autocmd("ColorSchemePre", {
    group = group,
    callback = function()
      vim.api.nvim_del_augroup_by_id(group)
    end,
  })

  local filetypes = vim.tbl_filter(function(ft)
    return ft ~= "terminal"
  end, opts.sidebars)
  if #filetypes > 0 then
    vim.api.nvim_create_autocmd("FileType", { group = group, pattern = filetypes, callback = mark_sidebar })
  end
  if vim.tbl_contains(opts.sidebars, "terminal") then
    vim.api.nvim_create_autocmd("TermOpen", { group = group, callback = mark_sidebar })
  end

  -- lualine creates its groups late, so hide the inactive ones once it has run
  if opts.hide_inactive_statusline then
    vim.schedule(function()
      for _, section in ipairs({ "a", "b", "c" }) do
        vim.api.nvim_set_hl(0, "lualine_" .. section .. "_inactive", highlights.StatusLineNC)
      end
    end)
  end
end

return M
