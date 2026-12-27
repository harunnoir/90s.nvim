-- Regenerate extras/: make extras
vim.opt.runtimepath:prepend(".")
print(("wrote %d extras"):format(require("farout.extras").build("extras")))
