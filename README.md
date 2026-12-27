# farout.nvim

A warm, dark, retro colorscheme for Neovim. One theme, no variants.
Inspired by [fcpg/vim-farout](https://github.com/fcpg/vim-farout).

## Requirements

Neovim 0.10+ and a true color terminal.

## Install

With [lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "thallada/farout.nvim",
  lazy = false,
  priority = 1000,
  opts = {},
  config = function(_, opts)
    require("farout").setup(opts)
    vim.cmd.colorscheme("farout")
  end,
}
```

## Configure

`setup()` is optional. These are the defaults:

```lua
require("farout").setup({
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
| `:Farout palette` | Swatch window; `<CR>` or `y` yanks a color |
| `:Farout transparency` | Toggle the transparent background |
| `:Farout extras [dir]` | Write the app themes to a directory |
| `:checkhealth farout` | Check your setup |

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
require("lualine").setup({ options = { theme = "farout" } })
require("barbecue").setup({ theme = "farout" })
vim.g.lightline = { colorscheme = "farout" }
```

Use the colors elsewhere (heirline, your own groups):

```lua
local c = require("farout").palette()
```

## Extras

Ready-made themes in [`extras/`](extras): Alacritty, bat / Sublime Text, btop, delta, Dunst, fish, foot, fzf,
Ghostty, GitUI, Helix, i3status-rust, iTerm2, kitty, lazygit, mako, Prism, Rio, sway, Terminator, Tilix, tmux,
WezTerm, Windows Terminal, Xfce Terminal, Xresources, yazi, zathura, Zellij.

## Develop

```
lua/farout/
  init.lua        setup, load, palette
  config.lua      options
  palette.lua     every color
  colors.lua      semantic roles
  theme.lua       assembles highlight groups
  terminal.lua    ANSI colors
  autocmds.lua    sidebars, statusline
  preview.lua     :Farout palette
  health.lua      :checkhealth
  groups/         editor, syntax, treesitter, lsp, kinds, plugins/
  extras/         one template per app
```

`make test` runs the checks, `make extras` rebuilds `extras/`, `make format` runs StyLua.
To add a plugin, put its groups in the matching file under `groups/plugins/`.

## Upgrading

- `farout-night`, `farout-storm`, `farout-moon` and `farout-day` are gone. Use `farout`.
- The `style`, `light_style`, `day_brightness` and `use_background` options are gone.
- Color names changed (`blue` is now `orange`, `green1` is now `sand`, and so on). Update `on_colors` overrides
  using `lua/farout/palette.lua`.

## License

Apache-2.0. Earlier versions were adapted from [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) by
Folke Lemaitre.
