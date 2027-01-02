
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.eclipse.swt.dnd.Clipboard
import org.eclipse.swt.widgets.Display
import org.eclipse.swt.widgets.Event
import org.allbinary.game.layout.GDClipboard
import org.allbinary.game.canvas.GDTextInputFocus
import org.eclipse.swt.widgets.Listener
import org.eclipse.swt.SWT
import org.eclipse.swt.dnd.TextTransfer
import org.eclipse.swt.dnd.Transfer

open class GDSwtClipboard : GDClipboard {
    companion object {
        private fun isTaken(display: Display?, event: Event?): Boolean {
            val keys: Int = event!!.stateMask and SWT.MODIFIER_MASK
            val isControl: Boolean = keys == SWT.MOD1 || keys == SWT.MOD1 or SWT.SHIFT
            if (keys == SWT.MOD1 && event!!.keyCode == 118 || keys == SWT.SHIFT && event!!.keyCode == SWT.INSERT) {
                return GDSwtClipboard.paste(display)
            }
            if (keys == SWT.MOD1 && (event!!.keyCode == 99 || event!!.keyCode == 120)) {
                val text: String? = GDTextInputFocus.getInstance()!!.copy(event!!.keyCode == 120)
                if (text!!.length > 0) {
                    GDSwtClipboard.copy(display, text)
                    return true
                }
            }
            val typed: Char = if (isControl && event!!.keyCode > 31 && event!!.keyCode < 127) event!!.keyCode.toChar() else event!!.character
            return GDTextInputFocus.getInstance()!!.key(GDSwtClipboard.key(event!!.keyCode), (if (typed.code < 32 || typed.code == 127) '\u0000' else typed), keys and SWT.SHIFT != 0, isControl)
        }

        private fun key(code: Int): Int {
            if (code == SWT.BS.code) {
                return GDTextInputFocus.KEY_BACKSPACE
            }
            if (code == SWT.DEL.code) {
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
            if (code == SWT.CR.code || code == SWT.KEYPAD_CR) {
                return GDTextInputFocus.KEY_ENTER
            }
            return if (code == SWT.ESC.code) GDTextInputFocus.KEY_ESCAPE else GDTextInputFocus.KEY_NONE
        }

        private fun copy(display: Display?, text: String?) {
            val clipboard: Clipboard = Clipboard(display)
            try {
                clipboard.setContents(arrayOf<Any?>(text), arrayOf<Transfer?>(TextTransfer.getInstance()))
            } finally {
                clipboard.dispose()
            }
        }

        private fun paste(display: Display?): Boolean {
            val clipboard: Clipboard = Clipboard(display)
            try {
                val text: Any? = clipboard.getContents(TextTransfer.getInstance())
                return GDTextInputFocus.getInstance()!!.paste(if (text == null) "" else text!!.toString())
            } finally {
                clipboard.dispose()
            }
            throw IllegalStateException()
        }

    }

    constructor() : super()

    private var isWatching: Boolean = false

    public override fun watchPaste() {
        val display: Display? = Display.getDefault()
        if (display!!.isDisposed()) {
            return
        }
        display!!.asyncExec(object : Runnable {
            public override fun run() {
                this@GDSwtClipboard.watch(display)
            }

        })
    }

    private fun watch(display: Display?) {
        if (this.isWatching || display!!.isDisposed()) {
            return
        }
        this.isWatching = true
        display!!.addFilter(SWT.KeyDown, object : Listener {
            public override fun handleEvent(event: Event?) {
                if (GDSwtClipboard.isTaken(display, event)) {
                    event!!.type = SWT.None
                    event!!.doit = false
                }
            }

        })
    }

}


