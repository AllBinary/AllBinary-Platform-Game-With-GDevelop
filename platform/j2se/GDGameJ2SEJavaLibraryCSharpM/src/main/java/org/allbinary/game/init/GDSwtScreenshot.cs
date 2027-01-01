// Generated Code Do Not Modify

using System;
using System.Linq;
using Files = java.nio.file.Files;
using Path = java.nio.file.Path;
using Paths = java.nio.file.Paths;
using GDScreenshot = org.allbinary.game.layout.GDScreenshot;
using SWT = org.eclipse.swt.SWT;
using ImageData = org.eclipse.swt.graphics.ImageData;
using ImageLoader = org.eclipse.swt.graphics.ImageLoader;
using Display = org.eclipse.swt.widgets.Display;
using DeviceFactory = org.microemu.device.DeviceFactory;
using SwtDeviceDisplay = org.microemu.device.swt.SwtDeviceDisplay;
using SwtMutableImage = org.microemu.device.swt.SwtMutableImage;

namespace org.allbinary.game.init;

public class GDSwtScreenshot : GDScreenshot
{
    // throws Exception
    public override void save(string filename)
    {
        Path target = Paths.get(filename).toAbsolutePath().normalize();
        Display display = Display.getDefault();
        ImageLoader loader = new ImageLoader();
        display.syncExec(new __SwtClosure_N66096((__swtSelf_N66096) => {
                SwtDeviceDisplay device = ((SwtDeviceDisplay) DeviceFactory.getDevice().getDeviceDisplay());
                SwtMutableImage frame = device.getDisplayImage();
                if (frame == null || frame.image.isDisposed()) {
                    throw new InvalidOperationException("No game frame available");
                }
                loader.data = new ImageData[] { frame.image.getImageData() };
            }));
        Files.createDirectories(target.getParent());
        loader.save(target.ToString(), SWT.IMAGE_PNG);
    }

    private sealed class __SwtClosure_N66096 : global::java.lang.Runnable
    {
        private readonly global::System.Action<__SwtClosure_N66096> callback1;

        public __SwtClosure_N66096(global::System.Action<__SwtClosure_N66096> callback1)
        {
            this.callback1 = callback1;
        }

        public void run() => callback1(this);
    }

}

