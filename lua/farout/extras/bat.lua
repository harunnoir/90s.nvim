return {
  path = "bat/farout.tmTheme",
  template = [==[
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>name</key><string>farout</string>
  <key>settings</key>
  <array>
    <dict><key>settings</key><dict>
      <key>background</key><string>${base}</string>
      <key>foreground</key><string>${fg}</string>
      <key>caret</key><string>${fg}</string>
      <key>selection</key><string>${selection}</string>
      <key>lineHighlight</key><string>${surface}</string>
    </dict></dict>
    <dict><key>scope</key><string>comment</string><key>settings</key><dict><key>foreground</key><string>${comment}</string><key>fontStyle</key><string>italic</string></dict></dict>
    <dict><key>scope</key><string>string</string><key>settings</key><dict><key>foreground</key><string>${sage}</string></dict></dict>
    <dict><key>scope</key><string>constant</string><key>settings</key><dict><key>foreground</key><string>${tangerine}</string></dict></dict>
    <dict><key>scope</key><string>keyword, storage</string><key>settings</key><dict><key>foreground</key><string>${rose}</string><key>fontStyle</key><string>italic</string></dict></dict>
    <dict><key>scope</key><string>keyword.control</string><key>settings</key><dict><key>foreground</key><string>${mauve}</string></dict></dict>
    <dict><key>scope</key><string>keyword.operator, punctuation</string><key>settings</key><dict><key>foreground</key><string>${subtle}</string></dict></dict>
    <dict><key>scope</key><string>entity.name.function, support.function</string><key>settings</key><dict><key>foreground</key><string>${orange}</string></dict></dict>
    <dict><key>scope</key><string>entity.name.type, support.type, support.class</string><key>settings</key><dict><key>foreground</key><string>${red}</string></dict></dict>
    <dict><key>scope</key><string>entity.name.tag</string><key>settings</key><dict><key>foreground</key><string>${orange}</string></dict></dict>
    <dict><key>scope</key><string>entity.other.attribute-name, variable.other.member</string><key>settings</key><dict><key>foreground</key><string>${sand}</string></dict></dict>
    <dict><key>scope</key><string>variable.parameter</string><key>settings</key><dict><key>foreground</key><string>${amber}</string></dict></dict>
    <dict><key>scope</key><string>variable.language</string><key>settings</key><dict><key>foreground</key><string>${coral}</string></dict></dict>
    <dict><key>scope</key><string>constant.character.escape</string><key>settings</key><dict><key>foreground</key><string>${mauve}</string></dict></dict>
    <dict><key>scope</key><string>string.regexp</string><key>settings</key><dict><key>foreground</key><string>${peach}</string></dict></dict>
    <dict><key>scope</key><string>markup.heading</string><key>settings</key><dict><key>foreground</key><string>${orange}</string><key>fontStyle</key><string>bold</string></dict></dict>
    <dict><key>scope</key><string>markup.inserted</string><key>settings</key><dict><key>foreground</key><string>${khaki}</string></dict></dict>
    <dict><key>scope</key><string>markup.deleted</string><key>settings</key><dict><key>foreground</key><string>${red}</string></dict></dict>
    <dict><key>scope</key><string>markup.changed</string><key>settings</key><dict><key>foreground</key><string>${mauve}</string></dict></dict>
  </array>
</dict>
</plist>
]==],
}
