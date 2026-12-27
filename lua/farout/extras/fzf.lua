return {
  path = "fzf/farout.sh",
  template = [==[
# farout for fzf: source this file
export FZF_DEFAULT_OPTS="$FZF_DEFAULT_OPTS \
  --color=bg+:${selection},bg:${base},fg:${sand},fg+:${cream} \
  --color=hl:${tangerine},hl+:${tangerine},border:${wine},gutter:${base} \
  --color=prompt:${amber},pointer:${tangerine},marker:${sage},spinner:${clay} \
  --color=info:${subtle},header:${rose}"
]==],
}
