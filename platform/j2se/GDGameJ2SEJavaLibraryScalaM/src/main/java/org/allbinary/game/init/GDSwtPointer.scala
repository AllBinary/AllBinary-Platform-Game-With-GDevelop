/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.org.allbinary.game.layout.GDPointer
import _root_.org.eclipse.swt.SWT
import _root_.org.eclipse.swt.graphics.Cursor
import _root_.org.eclipse.swt.graphics.ImageData
import _root_.org.eclipse.swt.graphics.PaletteData
import _root_.org.eclipse.swt.widgets.Display
import _root_.org.eclipse.swt.widgets.Event
import _root_.org.eclipse.swt.widgets.Listener
import _root_.org.eclipse.swt.widgets.Shell

final class GDSwtPointer extends GDPointer {
    import _root_.org.allbinary.game.init.GDSwtPointer.*

    private var tracking : Boolean = scala.compiletime.uninitialized

    override def watchButtons() : Unit = {
        val display : Display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(new Runnable {
                override def run() : Unit = {
                    GDSwtPointer.this.track(display)
                }

            })
    }

    private def track(display : Display) : Unit = {
        if (this.tracking || display.isDisposed()) {
            return
        }
        this.tracking = true
        // SWT button before the mouse listener queues the game gesture.
        display.addFilter(SWT.MouseDown, new Listener {
                override def handleEvent(event : Event) : Unit = {
                    GDSwtPointer.this.recordButton(event.button)
                }

            })
    }

    override def updateCursor(show : Boolean) : Unit = {
        val display : Display = Display.getDefault()
        if (display.isDisposed()) {
            return
        }
        display.asyncExec(new Runnable {
                override def run() : Unit = {
                    GDSwtPointer.this.updateShells(display, show)
                }

            })
    }

    private def updateShells(display : Display, show : Boolean) : Unit = {
        val key : String = classOf[GDSwtPointer].getName()

        {
            val array_N79601 = display.getShells()
            var index_N79601 : Int = 0
            while (index_N79601 < array_N79601.length) {
                val shell : Shell = array_N79601(index_N79601)
                index_N79601 += 1
                scala.util.boundary { (continue_N79601 : scala.util.boundary.Label[Unit]) ?=>
                    if (shell.isDisposed() || (shell.getParent() != null)) {
                        scala.util.boundary.break()(using continue_N79601)
                    }
                    if (show) {
                        if (shell.getData(key).isInstanceOf[Cursor]) {
                            shell.setCursor(shell.getData(key + ".original").asInstanceOf[Cursor])
                        }
                    } else {
                        if (!(shell.getData(key).isInstanceOf[Cursor])) {
                            shell.setData(key, this.hiddenCursor(display, shell))
                        }
                        if (shell.getCursor() != shell.getData(key)) {
                            shell.setData(key + ".original", shell.getCursor())
                            shell.setCursor(shell.getData(key).asInstanceOf[Cursor])
                        }
                    }
                }
            }
        }
    }

    private def hiddenCursor(display : Display, shell : Shell) : Cursor = {
        val image : ImageData = new ImageData(16, 16, 24, new PaletteData(0xff0000, 0xff00, 0xff))
        image.alphaData = new Array[Byte](256)
        val hidden : Cursor = new Cursor(display, image, 0, 0)
        shell.addListener(SWT.Dispose, new Listener {
                override def handleEvent(event : Event) : Unit = {
                    hidden.dispose()
                }

            })
        return hidden
    }

}

object GDSwtPointer {
    export GDPointer.{*}
}


