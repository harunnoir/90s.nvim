return {
  path = "tmux/farout.tmux",
  template = [==[
# farout for tmux
set -g mode-style "fg=${cream},bg=${selection}"
set -g message-style "fg=${amber},bg=${surface}"
set -g message-command-style "fg=${amber},bg=${surface}"
set -g pane-border-style "fg=${overlay}"
set -g pane-active-border-style "fg=${orange}"
set -g status-style "fg=${sand},bg=${surface}"
set -g status-left "#[fg=${base},bg=${orange},bold] #S #[default] "
set -g status-right "#[fg=${subtle}] %H:%M #[fg=${base},bg=${clay},bold] #h "
setw -g window-status-format " #I:#W "
setw -g window-status-current-format "#[fg=${amber},bg=${highlight},bold] #I:#W "
]==],
}
