return {
  path = "sway/farout",
  template = [==[
# include this file from your sway config
# class                  border      background  text      indicator   child_border
client.focused           ${orange}   ${orange}   ${base}   ${amber}    ${orange}
client.focused_inactive  ${highlight} ${highlight} ${fg}   ${highlight} ${highlight}
client.unfocused         ${overlay}  ${surface}  ${subtle} ${overlay}  ${overlay}
client.urgent            ${coral}    ${coral}    ${base}   ${coral}    ${coral}
]==],
}
