import QtQuick
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import Qt5Compat.GraphicalEffects   
import org.kde.plasma.components 3.0 as PlasmaComponents

ColumnLayout {
    id: root
    spacing: Kirigami.Units.smallSpacing
    property int caseLevel
    property bool isLastSeen
    property bool isCharging

    function batteryColor(level, charging) {
        if (charging)  return "#4CAF50"
        if (level < 20) return "#F44336"
        if (level < 50) return "#FF9800"
        return "#4CAF50"
    }

    RowLayout {
        Layout.fillWidth: true
        spacing: Kirigami.Units.mediumSpacing
        opacity: 1.0

        Kirigami.Icon {
            source: "builder-view-bottom-pane-symbolic"
            width:  Kirigami.Units.iconSizes.small
            height: Kirigami.Units.iconSizes.small
            Layout.alignment: Qt.AlignVCenter
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 5

            RowLayout {
                Layout.fillWidth: true

                PlasmaComponents.Label {
                    text: i18n("Case")
                    font.pixelSize: Kirigami.Units.gridUnit * 0.6
                    opacity: 0.7
                }

                Item { Layout.fillWidth: true }

                Rectangle {
                    visible: isCharging
                    width: 15
                    height: width
                    radius: width / 2
                    opacity: 0.8
                    color: "#FF9800"

                    Kirigami.Icon {
                        anchors.centerIn: parent
                        source: "sensors-voltage-symbolic"
                        width: parent.width * 0.6
                        height: width
                        opacity: 0.0
                    }
                    
                    layer.enabled: true
                    layer.effect: OpacityMask {
                        maskSource: Kirigami.Icon {
                            source: "sensors-voltage-symbolic"
                        }
                        width: parent.width * 0.6
                        height: width
                    }
                    
                    SequentialAnimation on scale {
                        running: parent.visible
                        loops: Animation.Infinite
                        NumberAnimation { to: 1.1; duration: 1000; easing.type: Easing.InOutQuad }
                        NumberAnimation { to: 1.0; duration: 1000; easing.type: Easing.InOutQuad }
                    }
                }

                PlasmaComponents.Label {
                    text: caseLevel + "%"
                    font.pixelSize: Kirigami.Units.gridUnit * 0.6
                    font.weight: Font.Medium
                }
            }

            Rectangle {
                Layout.fillWidth: true
                height: 4
                radius: 2
                color: Kirigami.ColorUtils.adjustColor(
                    Kirigami.Theme.textColor, {"alpha": -220})

                Rectangle {
                    width: parent.width * (caseLevel / 100)
                    height: parent.height
                    radius: parent.radius
                    opacity: (isLastSeen ? 0.2 : 1)
                    color: batteryColor(caseLevel, isCharging)
                }
            }

            PlasmaComponents.Label {
                visible: isLastSeen
                text: i18n("last seen")
                font.pixelSize: Kirigami.Units.gridUnit * 0.5
                font.italic: true
                opacity: 0.5
            }
        }
    }
}
