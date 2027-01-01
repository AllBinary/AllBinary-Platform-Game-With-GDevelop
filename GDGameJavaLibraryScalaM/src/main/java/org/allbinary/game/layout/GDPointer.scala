/* Generated Code Do Not Modify */
package org.allbinary.game.layout


class GDPointer {
    import _root_.org.allbinary.game.layout.GDPointer.{*}

    private var visible : Boolean = true

    @volatile
    private var latestButton_GDPointer : Int = 1

    @volatile
    private var rightPresses_GDPointer : Int = scala.compiletime.uninitialized

    def watchButtons() : Unit = {
    }

    final def recordButton(button : Int) : Unit = {
        if (button == 3) {
            this.rightPresses_GDPointer = this.rightPresses_GDPointer + 1
        }
        this.latestButton_GDPointer = button
    }

    /** Counts the presses of the right button. */
    final def rightPresses() : Int = {
        return this.rightPresses_GDPointer
    }

    final def latestButton() : Int = {
        return this.latestButton_GDPointer
    }

    final def setVisible(show : Boolean) : Unit = {
        if (this.visible != show) {
            this.visible = show
            this.updateCursor(show)
        }
    }

    def updateCursor(show : Boolean) : Unit = {
    }

}

object GDPointer {
    private var instance : GDPointer = new GDPointer()

    def getInstance() : GDPointer = {
        return GDPointer.instance
    }

    def install(pointer : GDPointer) : Unit = {
        GDPointer.instance = pointer
    }

}


