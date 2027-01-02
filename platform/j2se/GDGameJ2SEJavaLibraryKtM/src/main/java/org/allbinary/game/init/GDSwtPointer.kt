
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.eclipse.swt.graphics.Cursor
import org.eclipse.swt.widgets.Display
import org.eclipse.swt.widgets.Event
import org.allbinary.game.layout.GDPointer
import org.eclipse.swt.graphics.ImageData
import org.eclipse.swt.widgets.Listener
import org.eclipse.swt.graphics.PaletteData
import org.eclipse.swt.SWT
import org.eclipse.swt.widgets.Shell

open class GDSwtPointer : GDPointer {
    constructor() : super()

    private var tracking: Boolean = false

    public override fun watchButtons() {
        val display: Display? = Display.getDefault()
        if (display!!.isDisposed()) {
            return
        }
        display!!.asyncExec(object : Runnable {
            public override fun run() {
                this@GDSwtPointer.track(display)
            }

        })
    }

    private fun track(display: Display?) {
        if (this.tracking || display!!.isDisposed()) {
            return
        }
        this.tracking = true
        display!!.addFilter(SWT.MouseDown, object : Listener {
            public override fun handleEvent(event: Event?) {
                this@GDSwtPointer.recordButton(event!!.button)
            }

        })
    }

    public override fun updateCursor(show: Boolean) {
        val display: Display? = Display.getDefault()
        if (display!!.isDisposed()) {
            return
        }
        display!!.asyncExec(object : Runnable {
            public override fun run() {
                this@GDSwtPointer.updateShells(display, show)
            }

        })
    }

    private fun updateShells(display: Display?, show: Boolean) {
        val key: String? = GDSwtPointer::class.java.getName()
        for (shell in display!!.getShells()!!) {
            if (shell!!.isDisposed() || shell!!.getParent() != null) {
                continue
            }
            if (show) {
                if (shell!!.getData(key) is Cursor) {
                    shell!!.setCursor(shell!!.getData(key + ".original") as Cursor?)
                }
            } else {
                if (!(shell!!.getData(key) is Cursor)) {
                    shell!!.setData(key, this.hiddenCursor(display, shell))
                }
                if (shell!!.getCursor() !== shell!!.getData(key)) {
                    shell!!.setData(key + ".original", shell!!.getCursor())
                    shell!!.setCursor(shell!!.getData(key) as Cursor?)
                }
            }
        }
    }

    private fun hiddenCursor(display: Display?, shell: Shell?): Cursor? {
        val image: ImageData = ImageData(16, 16, 24, PaletteData(16711680, 65280, 255))
        image.alphaData = ByteArray(256)
        val hidden: Cursor = Cursor(display, image, 0, 0)
        shell!!.addListener(SWT.Dispose, object : Listener {
            public override fun handleEvent(event: Event?) {
                hidden.dispose()
            }

        })
        return hidden
    }

}


