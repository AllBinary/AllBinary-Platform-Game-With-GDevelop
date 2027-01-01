/* Generated Code Do Not Modify */
package org.allbinary.game.init

import _root_.java.nio.file.Files
import _root_.java.nio.file.Path
import _root_.java.nio.file.Paths
import _root_.org.allbinary.game.layout.GDScreenshot
import _root_.org.eclipse.swt.SWT
import _root_.org.eclipse.swt.graphics.ImageData
import _root_.org.eclipse.swt.graphics.ImageLoader
import _root_.org.eclipse.swt.widgets.Display
import _root_.org.microemu.device.DeviceFactory
import _root_.org.microemu.device.swt.SwtDeviceDisplay
import _root_.org.microemu.device.swt.SwtMutableImage

final class GDSwtScreenshot extends GDScreenshot {
    import _root_.org.allbinary.game.init.GDSwtScreenshot.*

    override def save(filename : String) : Unit = {
        val target : Path = Paths.get(filename).toAbsolutePath().normalize()
        val display : Display = Display.getDefault()
        val loader : ImageLoader = new ImageLoader()
        // Only snapshot the game's last published frame. Never capture the desktop.
        display.syncExec(new Runnable {
                override def run() : Unit = {
                    val device : SwtDeviceDisplay = DeviceFactory.getDevice().getDeviceDisplay().asInstanceOf[SwtDeviceDisplay]
                    val frame : SwtMutableImage = device.getDisplayImage()
                    if ((frame == null) || frame.image.isDisposed()) {
                        throw new IllegalStateException("No game frame available")
                    }
                    loader.data = Array[ImageData](frame.image.getImageData())
                }

            })
        Files.createDirectories(target.getParent())
        loader.save(target.toString(), SWT.IMAGE_PNG)
    }

}

object GDSwtScreenshot {
    export GDScreenshot.{*}
}


