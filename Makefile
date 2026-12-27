test:
	nvim --headless -u NONE -l tests/run.lua

extras:
	nvim --headless -u NONE -l scripts/build.lua

format:
	stylua lua colors plugin tests scripts

.PHONY: test extras format
