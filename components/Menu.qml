import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

import MyThings

Rectangle {
    id: sideMenu

    Layout.fillHeight: true
    color: Qt.darker(Material.background, 0.7)
    height: 300
    width: 200

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 10

        MenuButton {
            id: mangasButton
            labelText: "Mangas"
            iconSource: "qrc:/qt/qml/MyThings/assets/comic_bubble_24dp.svg"
            color: Qt.darker(Material.background, 0.7)
        }

        MenuButton {
            id: vinylesButton
            iconSource: "qrc:/qt/qml/MyThings/assets/album_24dp.svg"
            labelText: "Vinyls"
            color: Qt.darker(Material.background, 0.7)
        }
    }
}
