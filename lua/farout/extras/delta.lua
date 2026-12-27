return {
  path = "delta/farout.gitconfig",
  template = [==[
[delta "farout"]
    dark = true
    syntax-theme = farout
    minus-style = syntax "${diff_delete}"
    minus-emph-style = syntax "${maroon}"
    plus-style = syntax "${diff_add}"
    plus-emph-style = syntax "${diff_text}"
    line-numbers-minus-style = "${red}"
    line-numbers-plus-style = "${khaki}"
    line-numbers-zero-style = "${muted}"
    file-style = bold "${orange}"
    hunk-header-style = file line-number syntax
]==],
}
