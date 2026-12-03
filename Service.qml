import QtQuick

// Headless plugin: the shortcuts call bin/key, which drives DDC/CI through
// bin/ddc. Nothing is drawn here — no bar widget, no tray icon.
Item {
  id: root

  property var shell: null
}
