return {
  path = "helix/farout.toml",
  template = [==[
"ui.background" = { bg = "base" }
"ui.text" = "fg"
"ui.text.focus" = "amber"
"ui.cursor" = { fg = "base", bg = "fg" }
"ui.cursor.match" = { fg = "tangerine", modifiers = ["bold"] }
"ui.cursorline.primary" = { bg = "surface" }
"ui.selection" = { bg = "selection" }
"ui.linenr" = "muted"
"ui.linenr.selected" = "amber"
"ui.statusline" = { fg = "sand", bg = "surface" }
"ui.popup" = { bg = "surface" }
"ui.menu" = { fg = "fg", bg = "surface" }
"ui.menu.selected" = { bg = "selection" }
"ui.window" = "overlay"
"ui.help" = { bg = "surface" }
"ui.virtual.whitespace" = "highlight"
"comment" = { fg = "comment", modifiers = ["italic"] }
"constant" = "tangerine"
"string" = "sage"
"variable" = "fg"
"variable.parameter" = "amber"
"variable.builtin" = "coral"
"variable.other.member" = "sand"
"function" = "orange"
"type" = "red"
"keyword" = { fg = "rose", modifiers = ["italic"] }
"keyword.control" = "mauve"
"operator" = "subtle"
"punctuation" = "subtle"
"namespace" = "subtle"
"tag" = "orange"
"attribute" = "subtle"
"special" = "clay"
"markup.heading" = { fg = "orange", modifiers = ["bold"] }
"markup.raw" = "sage"
"markup.link.url" = "clay"
"diff.plus" = "khaki"
"diff.delta" = "mauve"
"diff.minus" = "red"
"error" = "coral"
"warning" = "amber"
"info" = "khaki"
"hint" = "clay"
"diagnostic.error" = { underline = { style = "curl", color = "coral" } }
"diagnostic.warning" = { underline = { style = "curl", color = "amber" } }

[palette]
base = "${base}"
surface = "${surface}"
overlay = "${overlay}"
highlight = "${highlight}"
selection = "${selection}"
muted = "${muted}"
comment = "${comment}"
subtle = "${subtle}"
fg = "${fg}"
amber = "${amber}"
orange = "${orange}"
tangerine = "${tangerine}"
red = "${red}"
coral = "${coral}"
mauve = "${mauve}"
rose = "${rose}"
clay = "${clay}"
khaki = "${khaki}"
sage = "${sage}"
sand = "${sand}"
]==],
}
