-- The single farout palette. Every color in the plugin comes from here.
---@class farout.Palette
local palette = {
  none = "NONE",

  -- backgrounds, darkest to lightest
  black = "#0a0605",
  base = "#0f0908",
  surface = "#1f1311",
  overlay = "#291916",
  highlight = "#392d2b",
  selection = "#4a2b23",

  -- foregrounds
  muted = "#6b4035", -- line numbers, guides
  comment = "#8f6455",
  subtle = "#a67458",
  fg = "#e0ccae",
  cream = "#f2ddbc",

  -- accents
  amber = "#f2a766",
  orange = "#d47d49",
  tangerine = "#ff9e64",
  red = "#bf472c",
  coral = "#df674c",
  maroon = "#66292f",
  wine = "#8a4b53",
  mauve = "#aa6b73",
  rose = "#a47a7a",
  clay = "#c69478",
  peach = "#bc907b",
  khaki = "#a4895c",
  sage = "#a4896f",
  sand = "#c4a98f",
}

return palette
