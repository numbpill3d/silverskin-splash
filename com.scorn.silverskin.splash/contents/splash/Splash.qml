/*
 * Silverskin splash: textless. A small white skin panel floats on a silver field:
 * chrome title strip with two round buttons, a spinning silver disc, and a black
 * header bar that fills with Plasma's real loading stages while a white glint runs.
 * Pure QML, no images, no fonts.
 */
import QtQuick

Rectangle {
    id: root
    property int stage
    readonly property real progress: Math.min(1, stage / 6)
    readonly property real u: Math.min(width, height) / 1080
    readonly property real k: u * 1.5
    color: "#e6e6e4"

    // light field: brighter toward the upper right
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            orientation: Gradient.Horizontal
            GradientStop { position: 0; color: "#cfcfcd" }
            GradientStop { position: 0.7; color: "#f2f2f0" }
            GradientStop { position: 1; color: "#fbfbf9" }
        }
    }
    // three faint diagonal swooshes
    Repeater {
        model: 3
        Rectangle {
            required property int index
            width: root.width * 1.6; height: (60 + index * 40) * root.u
            x: -root.width * 0.3; y: root.height * (0.35 + index * 0.16)
            rotation: -14 + index * 3; opacity: 0.35 - index * 0.08
            gradient: Gradient {
                GradientStop { position: 0; color: "#00ffffff" }
                GradientStop { position: 0.5; color: "#ffffff" }
                GradientStop { position: 1; color: "#00ffffff" }
            }
        }
    }

    Item {
        id: panel
        width: 360 * root.k; height: 118 * root.k
        anchors.centerIn: parent
        opacity: 0
        NumberAnimation on opacity { to: 1; duration: 400; running: true }

        Repeater {
            model: 5
            Rectangle { required property int index
                x: (3 + index * 2) * root.k; y: (5 + index * 2) * root.k; width: panel.width; height: panel.height
                radius: 8 * root.k; color: "#000000"; opacity: 0.05 }
        }
        Rectangle {
            anchors.fill: parent; radius: 6 * root.k
            color: "#ececea"; border.color: "#5c5e60"; border.width: 1
            clip: true
            Rectangle {
                id: strip
                x: 1; y: 1; width: parent.width - 2; height: 20 * root.k; radius: 5 * root.k
                gradient: Gradient {
                    GradientStop { position: 0; color: "#f4f4f4" }
                    GradientStop { position: 0.45; color: "#d6d6d6" }
                    GradientStop { position: 0.55; color: "#c7c7c7" }
                    GradientStop { position: 1; color: "#b2b2b0" }
                }
                Rectangle { y: parent.height - 1; width: parent.width; height: 1; color: "#5c5e60" }
                Rectangle { x: 4; y: 1; width: parent.width - 8; height: 1; color: "#ffffff" }
                Rectangle { x: 10 * root.k; anchors.verticalCenter: parent.verticalCenter; width: 70 * root.k; height: 4 * root.k; radius: 2 * root.k; color: "#141414"; opacity: 0.7 }
                Row {
                    anchors.right: parent.right; anchors.rightMargin: 7 * root.k
                    anchors.verticalCenter: parent.verticalCenter; spacing: 3 * root.k
                    Repeater { model: 2
                        Rectangle { width: 11 * root.k; height: width; radius: width / 2; border.color: "#5c5e60"
                            gradient: Gradient { GradientStop { position: 0; color: "#ffffff" } GradientStop { position: 1; color: "#cfcfcd" } } } }
                }
            }

            // spinning silver disc
            Item {
                id: disc
                x: 18 * root.k; y: strip.height + 16 * root.k
                width: 62 * root.k; height: width
                Rectangle { anchors.fill: parent; radius: width / 2; color: "#d6d6d6"; border.color: "#141414"; border.width: Math.max(1, root.k) }
                Canvas {
                    id: sheen
                    anchors.fill: parent
                    onWidthChanged: requestPaint()
                    onPaint: {
                        var c = getContext("2d"); c.reset();
                        var r = width / 2 - 1.5;
                        function wedge(a0, a1, col, op) {
                            c.globalAlpha = op; c.fillStyle = col; c.beginPath(); c.moveTo(width / 2, height / 2);
                            c.arc(width / 2, height / 2, r, a0, a1, false); c.closePath(); c.fill();
                        }
                        for (var k = 0; k < 2; k++) {
                            wedge(k * Math.PI, k * Math.PI + 1.2, "#ffffff", 0.95);
                            wedge(k * Math.PI + 0.7, k * Math.PI + 1.4, "#8c9cff", 0.6);
                        }
                    }
                    RotationAnimator on rotation { from: 0; to: 360; duration: 1600; loops: Animation.Infinite; running: true }
                }
                Rectangle { anchors.centerIn: parent; width: parent.width * 0.62; height: width; radius: width / 2; color: "transparent"; border.color: "#9a9a9a"; border.width: Math.max(1, root.k * 0.8) }
                Rectangle { anchors.centerIn: parent; width: parent.width * 0.3; height: width; radius: width / 2; color: "#f4f4f4"; border.color: "#141414"; border.width: Math.max(1, root.k) }
                Rectangle { anchors.centerIn: parent; width: parent.width * 0.12; height: width; radius: width / 2; color: "#141414" }
            }

            // black header bar = progress, inside a thin-ruled white well
            Rectangle {
                id: well
                x: disc.x + disc.width + 18 * root.k; y: disc.y + disc.height / 2 - height / 2
                width: parent.width - x - 18 * root.k; height: 16 * root.k; radius: 2 * root.k
                color: "#ffffff"; border.color: "#919598"; border.width: 1
                clip: true
                Rectangle {
                    id: fill
                    x: 1; y: 1; height: parent.height - 2
                    width: Math.max(height, (parent.width - 2) * root.progress)
                    color: "#141414"
                    Behavior on width { NumberAnimation { duration: 600; easing.type: Easing.OutCubic } }
                    Rectangle { width: parent.width; height: 1; color: "#4a4a4c" }
                    Rectangle {
                        id: glint
                        width: 26 * root.k; height: parent.height; y: 0
                        gradient: Gradient {
                            orientation: Gradient.Horizontal
                            GradientStop { position: 0; color: "#00ffffff" }
                            GradientStop { position: 0.5; color: "#88ffffff" }
                            GradientStop { position: 1; color: "#00ffffff" }
                        }
                        NumberAnimation on x { from: -glint.width; to: fill.width; duration: 1400; loops: Animation.Infinite; running: true }
                    }
                }
            }
            // six stage ticks under the bar
            Row {
                x: well.x; y: well.y + well.height + 8 * root.k; spacing: (well.width - 6 * 8 * root.k) / 5
                Repeater {
                    model: 6
                    Rectangle {
                        required property int index
                        width: 8 * root.k; height: width; radius: width / 2
                        color: index < root.stage ? "#141414" : "#ffffff"
                        border.color: "#5c5e60"; border.width: 1
                        Behavior on color { ColorAnimation { duration: 300 } }
                    }
                }
            }
        }
    }
}
