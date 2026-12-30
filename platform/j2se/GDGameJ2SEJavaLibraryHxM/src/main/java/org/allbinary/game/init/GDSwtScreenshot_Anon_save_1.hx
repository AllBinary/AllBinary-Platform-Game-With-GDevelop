// Generated Code Do Not Modify
package org.allbinary.game.init;

//import java.nio.file.Files;
//import java.nio.file.Path;
//import java.nio.file.Paths;
import org.allbinary.game.layout.GDScreenshot;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.ImageLoader;
import org.eclipse.swt.widgets.Display;
import org.microemu.device.DeviceFactory;
import org.microemu.device.swt.SwtDeviceDisplay;
import org.microemu.device.swt.SwtMutableImage;

@:allow(org.allbinary.game.init) class GDSwtScreenshot_Anon_save_1 implements Runnable {
    public var loader : ImageLoader;
    public function new(loader : ImageLoader) {
        this.loader = loader;
    }

    public function run() : Void {
        final device : SwtDeviceDisplay = (cast DeviceFactory.getDevice().getDeviceDisplay() : SwtDeviceDisplay);
        final frame : SwtMutableImage = device.getDisplayImage();
        if (frame == null || frame.image.isDisposed()) {
            throw new IllegalStateException("No game frame available");
        }
        loader.data = haxe.ds.Vector.fromArrayCopy(([frame.image.getImageData()] : Array<ImageData>));
    }

}

