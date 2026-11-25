import QtQuick
import Quickshell.Io

// Runs scripts/autotheme once a minute; the script keeps a dark theme and
// picks a new wallpaper once a day.
Item {
  Process { id: tick; command: [decodeURIComponent(Qt.resolvedUrl("scripts/autotheme").toString().replace(/^file:\/\//, "")), "tick"] }
  Timer { interval: 60000; repeat: true; running: true; triggeredOnStart: true; onTriggered: if (!tick.running) tick.running = true }
}
