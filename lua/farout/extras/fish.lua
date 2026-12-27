return {
  path = "fish/farout.fish",
  template = [==[
# farout for fish
set -g fish_color_normal ${fg_}
set -g fish_color_command ${orange_}
set -g fish_color_keyword ${rose_}
set -g fish_color_quote ${sage_}
set -g fish_color_redirection ${clay_}
set -g fish_color_end ${tangerine_}
set -g fish_color_error ${coral_}
set -g fish_color_param ${sand_}
set -g fish_color_comment ${comment_}
set -g fish_color_operator ${subtle_}
set -g fish_color_escape ${mauve_}
set -g fish_color_autosuggestion ${muted_}
set -g fish_color_selection --background=${selection_}
set -g fish_color_search_match --background=${selection_}
set -g fish_pager_color_prefix ${tangerine_}
set -g fish_pager_color_completion ${fg_}
set -g fish_pager_color_description ${comment_}
set -g fish_pager_color_selected_background --background=${selection_}
]==],
}
