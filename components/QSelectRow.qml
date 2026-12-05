// SPDX-License-Identifier: Apache-2.0
// Copyright (c) 2025-2026 QueMusic Contributors
//
// 列表行的选中底色：每行独立一张圆角卡片，行与行之间留出细缝，
// 不再把相邻选中行拼成一块。勾选/取消淡入淡出，点击再闪一层高光。
import QtQuick
import QueMusic 1.0

Rectangle {
    id: root

    property bool selected: false
    property int cornerRadius: Style.labelRadius

    color: "transparent"

    Rectangle {
        id: selectBg
        anchors.fill: parent
        radius: root.cornerRadius
        color: Theme.containColor
        opacity: root.selected ? 1 : 0
        // 选中/取消都淡入淡出，不再是“瞬间刷一块色”
        Behavior on opacity { NumberAnimation { duration: 160; easing.type: Easing.OutCubic } }
    }

    // 点击瞬间的高光：单独一层，取消选中时也能看到
    Rectangle {
        id: flashRect
        anchors.fill: parent
        radius: root.cornerRadius
        color: Theme.containOutColor
        opacity: 0
    }

    SequentialAnimation {
        id: flashAnimation
        NumberAnimation {
            target: flashRect
            property: "opacity"
            from: 0.18
            to: 0
            duration: 320
            easing.type: Easing.OutCubic
        }
    }

    function flash(): void {
        flashAnimation.restart()
    }

    // 委托被复用时复位高光，避免刚滑入的新行带着上一行的余辉
    function reset(): void {
        flashAnimation.stop()
        flashRect.opacity = 0
    }
}
