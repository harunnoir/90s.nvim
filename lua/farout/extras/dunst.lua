return {
  path = "dunst/farout.dunstrc",
  template = [==[
[global]
    frame_color = "${wine}"
    separator_color = frame

[urgency_low]
    background = "${surface}"
    foreground = "${sand}"

[urgency_normal]
    background = "${surface}"
    foreground = "${fg}"

[urgency_critical]
    background = "${surface}"
    foreground = "${cream}"
    frame_color = "${coral}"
]==],
}
