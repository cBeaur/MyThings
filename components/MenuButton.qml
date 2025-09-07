import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

ToolButton {
    id: menuButton

    Layout.fillWidth: true
    hoverEnabled: true
    property string color: ""
    property string iconSource: ""   // Add this
    property string labelText: ""

    background: Rectangle {
        anchors.fill: parent
        color: menuButton.hovered ? Qt.darker(menuButton.color, 0.8) : menuButton.color
        radius: 8
    }
    contentItem: Column {
        spacing: 4

        Image {
            Layout.alignment: Qt.AlignHCenter
            anchors.horizontalCenter: parent.horizontalCenter
            source: menuButton.iconSource
        }
        Label {
            anchors.horizontalCenter: parent.horizontalCenter
            color: Material.foreground
            font.pixelSize: 14
            text: menuButton.labelText
        }
    }
}
