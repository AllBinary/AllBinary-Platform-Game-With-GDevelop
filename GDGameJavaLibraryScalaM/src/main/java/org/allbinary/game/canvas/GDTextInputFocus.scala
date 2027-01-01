/* Generated Code Do Not Modify */
package org.allbinary.game.canvas

import _root_.org.allbinary.game.layer.GDGameLayer

/** Host capability to choose the text input that gets the keys. A host without it only marks the input as focused. */
class GDTextInputFocus {
    import _root_.org.allbinary.game.canvas.GDTextInputFocus.{KEY_NONE as _, KEY_BACKSPACE as _, KEY_DELETE as _, KEY_LEFT as _, KEY_RIGHT as _, KEY_HOME as _, KEY_END as _, KEY_ENTER as _, KEY_ESCAPE as _, *}
    def KEY_NONE : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_NONE
    def KEY_BACKSPACE : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_BACKSPACE
    def KEY_DELETE : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_DELETE
    def KEY_LEFT : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_LEFT
    def KEY_RIGHT : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_RIGHT
    def KEY_HOME : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_HOME
    def KEY_END : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_END
    def KEY_ENTER : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_ENTER
    def KEY_ESCAPE : Int = _root_.org.allbinary.game.canvas.GDTextInputFocus.KEY_ESCAPE

    def focus(layer : GDGameLayer) : Unit = {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(true)
    }

    /** The user clicked in this text input or somewhere else. */
    def click(layer : GDGameLayer, inside : Boolean) : Unit = {
        layer.getDimensionalBehavior().getAnimationBehavior().setFocus(inside)
    }

    /** Counts how often Enter was pressed in this text input since it got the focus. */
    def submissions(layer : GDGameLayer) : Int = {
        return 0
    }

    /** The user pressed the mouse in the text input, so many pixels behind its left side. */
    def press(layer : GDGameLayer, x : Int) : Unit = {
    }

    /** A key as the host has it: one of KEY_ or a character, 0 for none. False when the host does the usual with the key. */
    def key(key : Int, character : Char, isShift : Boolean, isControl : Boolean) : Boolean = {
        return false
    }

    /** The selected text for the clipboard, that is also taken out when it is cut. Empty when there is none. */
    def copy(isCut : Boolean) : String = {
        return ""
    }

    /** Puts text of the clipboard into the text input that has the keys. False when there is none. */
    def paste(text : String) : Boolean = {
        return false
    }

}

object GDTextInputFocus {
    val KEY_NONE : Int = 0

    val KEY_BACKSPACE : Int = 1

    val KEY_DELETE : Int = 2

    val KEY_LEFT : Int = 3

    val KEY_RIGHT : Int = 4

    val KEY_HOME : Int = 5

    val KEY_END : Int = 6

    val KEY_ENTER : Int = 7

    val KEY_ESCAPE : Int = 8

    private var service : GDTextInputFocus = new GDTextInputFocus()

    def install(service : GDTextInputFocus) : Unit = {
        GDTextInputFocus.service = service
    }

    def getInstance() : GDTextInputFocus = {
        return GDTextInputFocus.service
    }

}


