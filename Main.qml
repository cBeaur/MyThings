import QtQuick
import QtQuick.Controls
import QtQuick.Controls.Material
import QtQuick.Layouts

import MyThings

Window {
    height: 480
    title: qsTr("Hello World")
    visible: true
    width: 640

    Material.theme: Material.Dark
    Material.primary: Material.Pink
    Material.accent: Material.Indigo

    color: Material.background

    RowLayout {
        Menu {
            Layout.preferredHeight: Window.height
            Layout.preferredWidth: 0.1 * Window.width

        }

        // ColumnLayout {
        //     Layout.alignment: Qt.AlignHCenter
        //     spacing: 20
        //
        //     Button {
        //         Layout.alignment: Qt.AlignCenter
        //         highlighted: true
        //         text: "Hello World"
        //     }
        //     CheckBox {
        //         Layout.alignment: Qt.AlignCenter
        //         text: "My checkbox"
        //     }
        //     ComboBox {
        //         displayText: "My combobox"
        //     }
        // }
    }
}