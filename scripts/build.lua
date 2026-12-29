-- Regenerate extras/: make extras
vim.opt.runtimepath:prepend(".")
print(("wrote %d extras"):format(require("90s.extras").build("extras")))
