return {
  path = "wezterm/farout.toml",
  template = [==[
[metadata]
name = "farout"

[colors]
foreground = "${fg}"
background = "${base}"
cursor_bg = "${fg}"
cursor_fg = "${base}"
cursor_border = "${fg}"
selection_bg = "${selection}"
selection_fg = "${fg}"
split = "${overlay}"
ansi = ["${ansi0}", "${ansi1}", "${ansi2}", "${ansi3}", "${ansi4}", "${ansi5}", "${ansi6}", "${ansi7}"]
brights = ["${ansi8}", "${ansi9}", "${ansi10}", "${ansi11}", "${ansi12}", "${ansi13}", "${ansi14}", "${ansi15}"]
]==],
}
