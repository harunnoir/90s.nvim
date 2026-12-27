return {
  path = "yazi/farout.toml",
  template = [==[
[mgr]
cwd = { fg = "${clay}" }
find_keyword = { fg = "${tangerine}", bold = true }
border_style = { fg = "${highlight}" }

[status]
perm_type = { fg = "${orange}" }
perm_read = { fg = "${amber}" }
perm_write = { fg = "${coral}" }
perm_exec = { fg = "${sage}" }
]==],
}
