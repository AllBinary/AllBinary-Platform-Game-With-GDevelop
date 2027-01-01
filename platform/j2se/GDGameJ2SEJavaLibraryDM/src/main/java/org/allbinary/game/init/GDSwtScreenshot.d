// Generated Code Do Not Modify
module org_allbinary_game_init_GDSwtScreenshot;

import jall;
static import java_nio_file_Files;
static import java_nio_file_Path;
static import java_nio_file_Paths;
static import org_allbinary_game_layout_GDScreenshot;
static import org_eclipse_swt_SWT;
static import org_eclipse_swt_graphics_ImageData;
static import org_eclipse_swt_graphics_ImageLoader;
static import org_eclipse_swt_widgets_Display;
static import org_microemu_device_DeviceFactory;
static import org_microemu_device_swt_SwtDeviceDisplay;
static import org_microemu_device_swt_SwtMutableImage;

final class GDSwtScreenshot : org_allbinary_game_layout_GDScreenshot.GDScreenshot
{
    alias Files = java_nio_file_Files.Files;
    alias Path = java_nio_file_Path.Path;
    alias Paths = java_nio_file_Paths.Paths;
    alias GDScreenshot = org_allbinary_game_layout_GDScreenshot.GDScreenshot;
    alias SWT = org_eclipse_swt_SWT.SWT;
    alias ImageData = org_eclipse_swt_graphics_ImageData.ImageData;
    alias ImageLoader = org_eclipse_swt_graphics_ImageLoader.ImageLoader;
    alias Display = org_eclipse_swt_widgets_Display.Display;
    alias DeviceFactory = org_microemu_device_DeviceFactory.DeviceFactory;
    alias SwtDeviceDisplay = org_microemu_device_swt_SwtDeviceDisplay.SwtDeviceDisplay;
    alias SwtMutableImage = org_microemu_device_swt_SwtMutableImage.SwtMutableImage;
    static if (__traits(hasMember, org_allbinary_game_layout_GDScreenshot.GDScreenshot, "save") && __traits(getOverloads, org_allbinary_game_layout_GDScreenshot.GDScreenshot, "save").length > 0) alias save = org_allbinary_game_layout_GDScreenshot.GDScreenshot.save;
    

    override void save(string filename)
    {
        Path target = Paths.get(jbox(filename)).toAbsolutePath().normalize();
        Display display = Display.getDefault();
        ImageLoader loader = new ImageLoader();
        display.syncExec(new class JObjectBase, Runnable
        {

            override void run()
            {
                SwtDeviceDisplay device = jcast!(SwtDeviceDisplay)(DeviceFactory.getDevice().getDeviceDisplay());
                SwtMutableImage frame = device.getDisplayImage();
                if (frame is null || frame.image.isDisposed()) {
                    throw jthrowable(new JIllegalStateException("No game frame available"));
                }
                loader.data = jtyped(cast(ImageData[])[frame.image.getImageData()]);
            }
        });
        Files.createDirectories(target.getParent());
        loader.save(jstr(target), SWT.IMAGE_PNG);
    }
}

