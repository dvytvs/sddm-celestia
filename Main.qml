import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    width: 1920
    height: 1080

    // Фоновое изображение
    Image {
        anchors.fill: parent
        source: "theme.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    // Блок входа
    ColumnLayout {
        anchors.centerIn: parent
        spacing: 25

        // Время и приветствие
        Column {
            Layout.alignment: Qt.AlignHCenter
            spacing: 5

            Text {
                text: "ようこそ"
                color: "white"
                font.pixelSize: 56
                font.bold: true
                anchors.horizontalCenter: parent.horizontalCenter
            }
            
            Text {
                id: timeText
                color: "white"
                font.pixelSize: 72
                anchors.horizontalCenter: parent.horizontalCenter
                Timer {
                    interval: 1000; running: true; repeat: true
                    onTriggered: timeText.text = Qt.formatTime(new Date(), "hh:mm AP")
                }
            }
        }
        
        Item { height: 20 }

        // Поля ввода
        ColumnLayout {
            spacing: 12
            
            TextField {
                id: usernameField
                text: userModel.lastUser
                placeholderText: "Username"
                Layout.preferredWidth: 350
                Layout.preferredHeight: 45
                font.pixelSize: 18
                background: Rectangle { 
                    color: "transparent"
                    border.color: "#88ffffff"
                    border.width: 1
                    radius: 25 
                }
                color: "white"
                leftPadding: 20
            }

            TextField {
                id: passwordField
                placeholderText: "Password"
                echoMode: TextInput.Password
                Layout.preferredWidth: 350
                Layout.preferredHeight: 45
                font.pixelSize: 18
                focus: true
                background: Rectangle { 
                    color: "transparent"
                    border.color: "#88ffffff"
                    border.width: 1
                    radius: 25 
                }
                color: "white"
                leftPadding: 20
                Keys.onReturnPressed: sddm.login(usernameField.text, passwordField.text, sessionBox.currentIndex)
            }
        }

        // Кнопка Login
        Button {
            id: loginButton
            text: "Login"
            Layout.preferredWidth: 350
            Layout.preferredHeight: 50
            Layout.topMargin: 10
            
            contentItem: Text {
                text: parent.text
                color: "white"
                font.pixelSize: 20
                font.bold: true
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
            }
            
            background: Rectangle {
                color: "#ff4d88"
                radius: 25
            }
            
            onClicked: sddm.login(usernameField.text, passwordField.text, sessionBox.currentIndex)
        }

        // --- ВЫБОР СЕССИИ ---
        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 10
            
            Text {
                text: "Session:"
                color: "white"
                font.pixelSize: 16
                opacity: 0.7
            }

            // Используем стандартный ComboBox
            ComboBox {
                id: sessionBox
                model: sessionModel
                currentIndex: sessionModel.lastIndex
                textRole: "name"
                Layout.preferredWidth: 150
                
                background: Rectangle { color: "transparent" }
                contentItem: Text {
                    text: sessionBox.displayText
                    color: "#ff4d88"
                    font.pixelSize: 16
                    font.bold: true
                    verticalAlignment: Text.AlignVCenter
                }
            }
        }
    }
}
