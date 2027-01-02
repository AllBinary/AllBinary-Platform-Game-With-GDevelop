
/* Generated Code Do Not Modify */
package org.allbinary.game.init

import org.microemu.device.DeviceDisplay
import org.microemu.device.DeviceFactory
import org.eclipse.swt.widgets.Display
import java.nio.file.Files
import org.allbinary.game.layout.GDScreenshot
import org.eclipse.swt.graphics.ImageData
import org.eclipse.swt.graphics.ImageLoader
import java.nio.file.Path
import java.nio.file.Paths
import org.eclipse.swt.SWT
import org.microemu.device.swt.SwtDeviceDisplay
import org.microemu.device.swt.SwtMutableImage

open class GDSwtScreenshot : GDScreenshot {
    constructor() : super()

    public override fun save(filename: String?) {
        val target: Path? = Paths.get(filename)!!.toAbsolutePath()!!.normalize()
        val display: Display? = Display.getDefault()
        val loader: ImageLoader = ImageLoader()
        display!!.syncExec(object : Runnable {
            public override fun run() {
                val device: SwtDeviceDisplay = DeviceFactory.getDevice().getDeviceDisplay() as SwtDeviceDisplay
                val frame: SwtMutableImage? = device.getDisplayImage()
                if (frame == null || frame!!.image!!.isDisposed()) {
                    throw IllegalStateException("No game frame available")
                }
                loader.data = arrayOf<ImageData?>(frame!!.image!!.getImageData())
            }

        })
        Files.createDirectories(target!!.getParent())
        loader.save(target!!.toString(), SWT.IMAGE_PNG)
    }

}


