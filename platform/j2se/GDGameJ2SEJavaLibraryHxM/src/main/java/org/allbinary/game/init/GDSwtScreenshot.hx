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

@:allow(org.allbinary.game.init) class GDSwtScreenshot extends GDScreenshot {
    // throws Exception
    public override function save(filename : String) : Void {
        final target : Path = Paths.get(filename).toAbsolutePath().normalize();
        final display : Display = Display.getDefault();
        final loader : ImageLoader = new ImageLoader();
        display.syncExec(new GDSwtScreenshot_Anon_save_1(loader));
        Files.createDirectories(target.getParent());
        loader.save(Std.string(target), SWT.IMAGE_PNG);
    }

    public function new() {
        super();
    }
}

