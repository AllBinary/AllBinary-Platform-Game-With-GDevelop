/* Generated Code Do Not Modify */
package org.allbinary.game.init;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import org.allbinary.game.layout.GDScreenshot;
import org.eclipse.swt.SWT;
import org.eclipse.swt.graphics.ImageData;
import org.eclipse.swt.graphics.ImageLoader;
import org.eclipse.swt.widgets.Display;
import org.microemu.device.DeviceFactory;
import org.microemu.device.swt.SwtDeviceDisplay;
import org.microemu.device.swt.SwtMutableImage;

@groovy.transform.CompileStatic
public final class GDSwtScreenshot extends GDScreenshot {
    @Override
    public void save(final String filename) throws Exception {
        final Path target = Paths.get(filename).toAbsolutePath().normalize();
        final Display display = Display.getDefault();
        final ImageLoader loader = new ImageLoader();
        // Only snapshot the game's last published frame. Never capture the desktop.
        display.syncExec(new Runnable() {
                @Override
                public void run() {
                    final SwtDeviceDisplay device = ((SwtDeviceDisplay) DeviceFactory.getDevice().getDeviceDisplay());
                    final SwtMutableImage frame = device.getDisplayImage();
                    if (frame == null || frame.@image.isDisposed()) {
                        throw new IllegalStateException('No game frame available');
                    }
                    loader.@data = new ImageData[] {frame.@image.getImageData()};
                }

            });
        Files.createDirectories(target.getParent());
        loader.save(target.toString(), SWT.IMAGE_PNG);
    }

}


