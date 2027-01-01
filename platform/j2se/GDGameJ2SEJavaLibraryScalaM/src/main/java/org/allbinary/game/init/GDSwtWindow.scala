/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.game.canvas.GDProjectEditor
import _root_.org.allbinary.game.layout.GDWindow
import _root_.org.eclipse.swt.SWT
import _root_.org.eclipse.swt.widgets.Display
import _root_.org.eclipse.swt.widgets.Event
import _root_.org.eclipse.swt.widgets.Listener
import _root_.org.eclipse.swt.widgets.Shell

final class GDSwtWindow extends GDWindow {
    import _root_.org.allbinary.game.init.GDSwtWindow.{*}

    private var isWatching : Boolean = scala.compiletime.uninitialized

    override def watchClose() : Unit = {
        val display : Display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(new Runnable {
                override def run() : Unit = {
                    GDSwtWindow.this.watch(display)
                }

            })
    }

    private def watch(display : Display) : Unit = {
        if (this.isWatching || display.isDisposed()) {
            return
        }
        this.isWatching = true
        display.addFilter(SWT.Close, new Listener {
                override def handleEvent(event : Event) : Unit = {
                    if (!(event.widget.isInstanceOf[Shell])) {
                        return
                    }
                    val shell : Shell = event.widget.asInstanceOf[Shell]
                    if ((shell.getParent() != null) || GDProjectEditor.getInstance().mayClose()) {
                        return
                    }
                    event.doit = false
                    // The other listeners of the window end the program without a look at doit.
                    event.`type` = SWT.None
                    // The question is in the window, so the user has to see it.
                    if (shell.getMinimized()) {
                        shell.setMinimized(false)
                    }
                    shell.setActive()
                }

            })
    }

    override def close() : Unit = {
        val display : Display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(new Runnable {
                override def run() : Unit = {
                    GDSwtWindow.closeShells(display)
                }

            })
    }

}

object GDSwtWindow {
    export GDWindow.{*}
    private def closeShells(display : Display) : Unit = {
        if (display.isDisposed()) {
            return
        }
        val shells : Array[Shell] = display.getShells()

        {
            var index : Int = 0
            while (index < shells.length) {
                if (!shells(index).isDisposed() && (shells(index).getParent() == null)) {
                    shells(index).dispose()
                }
                index += 1
            }
        }
    }

}


