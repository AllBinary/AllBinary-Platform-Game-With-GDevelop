
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.eclipse.swt.widgets.Display
import org.eclipse.swt.widgets.Event
import org.allbinary.game.canvas.GDProjectEditor
import org.allbinary.game.layout.GDWindow
import org.eclipse.swt.widgets.Listener
import org.eclipse.swt.SWT
import org.eclipse.swt.widgets.Shell

open class GDSwtWindow : GDWindow {
    companion object {
        private fun closeShells(display: Display?) {
            if (display!!.isDisposed()) {
                return
            }
            val shells: Array<Shell?>? = display!!.getShells()
            var index: Int = 0
            while (index < shells!!.size) {
                if (!shells!![index]!!.isDisposed() && shells!![index]!!.getParent() == null) {
                    shells!![index]!!.dispose()
                }
                index++
            }
        }

    }

    constructor() : super()

    private var isWatching: Boolean = false

    public override fun watchClose() {
        val display: Display? = Display.getDefault()
        if (display!!.isDisposed()) {
            return
        }
        display!!.asyncExec(object : Runnable {
            public override fun run() {
                this@GDSwtWindow.watch(display)
            }

        })
    }

    private fun watch(display: Display?) {
        if (this.isWatching || display!!.isDisposed()) {
            return
        }
        this.isWatching = true
        display!!.addFilter(SWT.Close, object : Listener {
            public override fun handleEvent(event: Event?) {
                if (!(event!!.widget is Shell)) {
                    return
                }
                val shell: Shell? = event!!.widget as Shell?
                if (shell!!.getParent() != null || GDProjectEditor.getInstance()!!.mayClose()) {
                    return
                }
                event!!.doit = false
                event!!.type = SWT.None
                if (shell!!.getMinimized()) {
                    shell!!.setMinimized(false)
                }
                shell!!.setActive()
            }

        })
    }

    public override fun close() {
        val display: Display? = Display.getDefault()
        if (display!!.isDisposed()) {
            return
        }
        display!!.asyncExec(object : Runnable {
            public override fun run() {
                GDSwtWindow.closeShells(display)
            }

        })
    }

}


