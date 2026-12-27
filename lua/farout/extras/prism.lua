return {
  path = "prism/farout.css",
  template = [==[
code[class*="language-"], pre[class*="language-"] { color: ${fg}; background: ${base}; }
.token.comment, .token.prolog, .token.doctype { color: ${comment}; font-style: italic; }
.token.punctuation, .token.operator { color: ${subtle}; }
.token.keyword, .token.atrule { color: ${rose}; }
.token.string, .token.char, .token.attr-value { color: ${sage}; }
.token.number, .token.boolean, .token.constant { color: ${tangerine}; }
.token.function, .token.tag { color: ${orange}; }
.token.class-name, .token.builtin { color: ${red}; }
.token.property, .token.attr-name { color: ${sand}; }
.token.regex { color: ${peach}; }
]==],
}
