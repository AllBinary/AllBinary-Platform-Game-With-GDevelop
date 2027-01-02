
/* Generated Code Do Not Modify */
package org.allbinary.game.layout


open class GDPointer : java.lang.Object {
    companion object {
        private var instance: GDPointer? = GDPointer()

        fun getInstance(): GDPointer? {
            return GDPointer.instance
        }

        fun install(pointer: GDPointer?) {
            GDPointer.instance = pointer
        }

    }

    constructor() : super()

    private var visible: Boolean = true

    private var latestButton: Int = 1

    private var rightPresses: Int = 0

    open fun watchButtons() {
    }

    open fun recordButton(button: Int) {
        if (button == 3) {
            this.rightPresses = this.rightPresses + 1
        }
        this.latestButton = button
    }

    open fun rightPresses(): Int {
        return this.rightPresses
    }

    open fun latestButton(): Int {
        return this.latestButton
    }

    open fun setVisible(show: Boolean) {
        if (this.visible != show) {
            this.visible = show
            this.updateCursor(show)
        }
    }

    open fun updateCursor(show: Boolean) {
    }

}


