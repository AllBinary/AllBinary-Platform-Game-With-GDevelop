/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.game.canvas.GDTextInputFocus
import _root_.org.allbinary.game.layout.GDClipboard
import _root_.org.eclipse.swt.SWT
import _root_.org.eclipse.swt.dnd.Clipboard
import _root_.org.eclipse.swt.dnd.TextTransfer
import _root_.org.eclipse.swt.dnd.Transfer
import _root_.org.eclipse.swt.widgets.Display
import _root_.org.eclipse.swt.widgets.Event
import _root_.org.eclipse.swt.widgets.Listener

final class GDSwtClipboard extends GDClipboard {
    import _root_.org.allbinary.game.init.GDSwtClipboard.{*}

    private var isWatching : Boolean = scala.compiletime.uninitialized

    override def watchPaste() : Unit = {
        val display : Display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(new Runnable {
                override def run() : Unit = {
                    GDSwtClipboard.this.watch(display)
                }

            })
    }

    private def watch(display : Display) : Unit = {
        if (this.isWatching || display.isDisposed()) {
            return
        }
        this.isWatching = true
        display.addFilter(SWT.KeyDown, new Listener {
                override def handleEvent(event : Event) : Unit = {
                    if (GDSwtClipboard.isTaken(display, event)) {
                        // The key itself must not reach the game too.
                        event.`type` = SWT.None
                        event.doit = false
                    }
                }

            })
    }

}

object GDSwtClipboard {
    export GDClipboard.{*}
    private def isTaken(display : Display, event : Event) : Boolean = {
        val keys : Int = event.stateMask & SWT.MODIFIER_MASK
        val isControl : Boolean = (keys == SWT.MOD1) || (keys == (SWT.MOD1 | SWT.SHIFT))
        if (((keys == SWT.MOD1) && (event.keyCode == 'v')) || ((keys == SWT.SHIFT) && (event.keyCode == SWT.INSERT))) {
            return GDSwtClipboard.paste(display)
        }
        if ((keys == SWT.MOD1) && ((event.keyCode == 'c') || (event.keyCode == 'x'))) {
            val text : String = GDTextInputFocus.getInstance().copy(event.keyCode == 'x')
            if (text.length() > 0) {
                GDSwtClipboard.copy(display, text)
                return true
            }
        }
        // With Ctrl the character is a control code, so the letter of the key is given.
        val typed : Char = (if ((isControl && (event.keyCode > 31)) && (event.keyCode < 127)) event.keyCode.toChar else event.character)
        return GDTextInputFocus.getInstance().key(GDSwtClipboard.key(event.keyCode), (if ((typed < 32) || (typed == 127)) (0).toChar else typed), (keys & SWT.SHIFT) != 0, isControl)
    }

    private def key(code : Int) : Int = {
        if (code == SWT.BS) {
            return GDTextInputFocus.KEY_BACKSPACE
        }
        if (code == SWT.DEL) {
            return GDTextInputFocus.KEY_DELETE
        }
        if (code == SWT.ARROW_LEFT) {
            return GDTextInputFocus.KEY_LEFT
        }
        if (code == SWT.ARROW_RIGHT) {
            return GDTextInputFocus.KEY_RIGHT
        }
        if (code == SWT.HOME) {
            return GDTextInputFocus.KEY_HOME
        }
        if (code == SWT.END) {
            return GDTextInputFocus.KEY_END
        }
        if ((code == SWT.CR) || (code == SWT.KEYPAD_CR)) {
            return GDTextInputFocus.KEY_ENTER
        }
        return (if (code == SWT.ESC) GDTextInputFocus.KEY_ESCAPE else GDTextInputFocus.KEY_NONE)
    }

    private def copy(display : Display, text : String) : Unit = {
        val clipboard : Clipboard = new Clipboard(display)
        try {
            clipboard.setContents(Array[Object](text), Array[Transfer](TextTransfer.getInstance()))
        } finally {
            clipboard.dispose()
        }
    }

    private def paste(display : Display) : Boolean = {
        val clipboard : Clipboard = new Clipboard(display)
        try {
            val text : Object = clipboard.getContents(TextTransfer.getInstance())
            // Without text the editor can still paste what was copied in its tree.
            return GDTextInputFocus.getInstance().paste((if (text == null) "" else text.toString()))
        } finally {
            clipboard.dispose()
        }
        throw new IllegalStateException()
    }

}


