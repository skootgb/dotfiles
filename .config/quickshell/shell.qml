import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import Quickshell.Services.UPower
import QtQuick

PanelWindow {
  id: bar
  anchors {top: true; left: true; right: true}
  margins {top: 11; left: 13; right: 13; }
  implicitHeight: 30
  color: "transparent"

  Rectangle {
    id: background
    anchors.fill: parent
    radius: 7
    color: "#040e0d"
  }

  SystemClock {
    id: clock
    precision: SystemClock.Minutes
  }

  Text {
    anchors.centerIn: parent
    text: Qt.formatDateTime(clock.date, "hh:mm")
    color: "#FFF7E8"
    font.family: "roboto-mono"
    font.pixelSize: 14
  }

  readonly property var workspaceIds: {
    let max = 5;
    for (const ws of Hyprland.workspaces.values) {
      if (ws.id > max) max = ws.id;
    }
    return Array.from({length: max}, (_, i) => i + 1);
  }

  readonly property var battery: UPower.displayDevice
  readonly property int percent: Math.round(battery.percentage * 100)
  readonly property bool charging: battery.state === UPowerDeviceState.Charging

  property string cpuTemp: "--"

  FileView {
    id: cputemp
    path: "/sys/class/hwmon/hwmon3/temp1_input"
    onLoaded: cpuTemp = Math.round(Number(cputemp.text()) / 1000) + "\u00B0C"
  }


  property string ramText: "--"

  FileView {
    id: meminfo
    path: "/proc/meminfo"
    onLoaded: {
      const t = meminfo.text();
      const total = Number(t.match(/MemTotal:\s+(\d+)/)[1]);
      const avail = Number(t.match(/MemAvailable:\s+(\d+)/)[1]);
      const usedGiB = (total - avail) / 1048576;
      const totalGiB = total / 1048576;
      ramText = "󰍛 " + usedGiB.toFixed(1) + " GB";
  }
}

  Timer {
    interval: 2000
    running: true
    repeat: true
    onTriggered: {
      meminfo.reload()
      cputemp.reload()
    } 

}



  Row {
    anchors.left: parent.left
    anchors.leftMargin: 12
    anchors.verticalCenter: parent.verticalCenter
    spacing: 6

    Repeater {
      model: bar.workspaceIds

      Rectangle {
        required property int modelData

        readonly property bool focused: Hyprland.focusedWorkspace !== null
                                        && Hyprland.focusedWorkspace.id === modelData

        width: focused ? 28 : 12
        height: 12
        radius: 5
        color: focused ? "#3dd1b0" : "#0a1816"

        Behavior on width {
          NumberAnimation { duration: 200; easing.type: Easing.OutCubic }
        }

        MouseArea {
          anchors.fill: parent
          onClicked: Hyprland.dispatch("workspace " + parent.modelData)
        

  
        }
      }
    }
  }

  Row {
    anchors.right: parent.right
    anchors.rightMargin: 12
    anchors.verticalCenter: parent.verticalCenter
    spacing: 10

    Text { 
      text: cpuTemp
      color: "#FFF7E8"
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 14
    }

    Text {
      text: ramText
      color: "#FFF7E8"
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 14
    }

    Text {
      visible: battery.isLaptopBattery && charging
      text:""
      color: "#FFF7E8"
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 14
    }

    Text {
      visible: battery.isLaptopBattery
      text: percent >= 75 ? ""
            : percent >= 50 ? ""
            : percent <= 25 ? ""
            : ""
      color: "#FFF7E8"
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 14
    }

    Text {
      visible: battery.isLaptopBattery
      text: percent + "%"
      color: "#FFF7E8"
      font.family: "roboto-mono"
      font.pixelSize: 14
    }

  
     
    Text {
      text: ""
      color: "#FFF7E8"
      font.family: "JetBrainsMono Nerd Font"
      font.pixelSize: 14
    }
  }
}
