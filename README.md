# 90s.nvim

A warm, dark, 90s retro colorscheme for Neovim. One theme, no variants.
Inspired by [fcpg/vim-farout](https://github.com/fcpg/vim-farout).

## Requirements

Neovim 0.10+ and a true color terminal.

## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "harunnoir/90s.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("90s").setup(opts)
    vim.cmd.colorscheme("90s")
  end,
}
```

## Configure

`setup()` is optional. These are the defaults:

```lua
require("90s").setup({
  transparent = false,
  terminal_colors = true,
  dim_inactive = false,
  hide_inactive_statusline = false,
  lualine_bold = false,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = {},
    variables = {},
    sidebars = "dark", -- "dark" | "normal" | "transparent"
    floats = "dark",
  },
  sidebars = { "qf", "help" },
  plugins = {
    ai = true, completion = true, debug = true, editor = true, explorer = true, git = true,
    markdown = true, mini = true, motion = true, picker = true, snacks = true, ui = true,
  },
  on_colors = function(colors) end,
  on_highlights = function(highlights, colors) end,
})
```

```lua
-- example: the original, dimmer comments
on_colors = function(colors)
  colors.comment = "#6b4035"
end
```

## Commands

| Command | What it does |
| --- | --- |
| `:Nineties palette` | Swatch window; `<CR>` or `y` yanks a color |
| `:Nineties transparency` | Toggle the transparent background |
| `:Nineties extras [dir]` | Write the app themes to a directory |
| `:checkhealth 90s` | Check your setup |

## Plugin support

| Category | Plugins |
| --- | --- |
| ai | copilot, supermaven, codeium, avante, codecompanion |
| completion | nvim-cmp, blink.cmp |
| debug | nvim-dap, dap-ui, dap-virtual-text, neotest, overseer, coverage |
| editor | indent-blankline, hlchunk, treesitter-context, rainbow-delimiters, illuminate, ufo, yanky, hlargs, hlslens, todo-comments, visual-multi, multicursor, scrollbar, satellite |
| explorer | neo-tree, nvim-tree, oil |
| git | gitsigns, gitgutter, neogit, diffview, git-conflict, octo, mini.diff |
| markdown | render-markdown, markview, obsidian, headlines |
| mini | the mini.nvim modules |
| motion | flash, hop, leap, sneak, harpoon |
| picker | telescope, fzf-lua, grug-far |
| snacks | snacks.nvim |
| ui | which-key, noice, notify, fidget, lazy, mason, dashboard, alpha, trouble, bqf, quicker, glance, lspsaga, incline, toggleterm, barbar, bufferline, dropbar, aerial, outline, navic |

Statusline themes:

```lua
require("lualine").setup({ options = { theme = "90s" } })
require("barbecue").setup({ theme = "90s" })
vim.g.lightline = { colorscheme = "90s" }
```

Use the colors elsewhere (heirline, your own groups):

```lua
local c = require("90s").palette()
```

## Extras

Ready-made themes in [`extras/`](extras): Alacritty, bat / Sublime Text, btop, delta, Dunst, fish, foot, fzf,
Ghostty, GitUI, Helix, i3status-rust, iTerm2, kitty, lazygit, mako, Prism, Rio, sway, Terminator, Tilix, tmux,
WezTerm, Windows Terminal, Xfce Terminal, Xresources, yazi, zathura, Zellij.

## Develop

```
lua/90s/
  init.lua        setup, load, palette
  config.lua      options
  palette.lua     every color
  colors.lua      semantic roles
  theme.lua       assembles highlight groups
  terminal.lua    ANSI colors
  autocmds.lua    sidebars, statusline
  preview.lua     :Nineties palette
  health.lua      :checkhealth
  groups/         editor, syntax, treesitter, lsp, kinds, plugins/
  extras/         one template per app
```

`make test` runs the checks, `make extras` rebuilds `extras/`, `make format` runs StyLua.
To add a plugin, put its groups in the matching file under `groups/plugins/`.

## Upgrading

- The colorscheme was renamed from `farout` to `90s`. Use `:colorscheme 90s` and `require("90s")`.
- `farout-night`, `farout-storm`, `farout-moon` and `farout-day` are gone. Use `90s`.
- The `style`, `light_style`, `day_brightness` and `use_background` options are gone.
- Color names changed (`blue` is now `orange`, `green1` is now `sand`, and so on). Update `on_colors` overrides
  using `lua/90s/palette.lua`.

## License

Apache-2.0. Earlier versions were adapted from [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) by
Folke Lemaitre.
