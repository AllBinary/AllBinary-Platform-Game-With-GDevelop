# Generated Code Do Not Modify
# package org.allbinary.game.init

from __future__ import annotations

from java.lang.JavaRuntimeStatic import java_inherited_overloads
from java.lang.JavaRuntimeStatic import java_predicate
from java.lang.JavaRuntimeStatic import java_str, java_float_str, java_double_str, java_idiv, java_ldiv, java_irem, java_fdiv, java_frem, java_d2i, java_d2l, java_string_hash, java_compare_to, java_box_same, java_box_hash, java_unbox, java_round
from java.lang.JavaRuntimeStatic import java_substring, java_last_index_of, java_split, java_get_bytes, java_new_string, java_int_to_string
from org.allbinary.game.layout.GDScreenshot import GDScreenshot


@java_inherited_overloads
class GDSwtScreenshot(GDScreenshot):

    def __init__(self) -> None:
        super().__init__()
    

    # throws Exception
    def save(self, filename: str) -> None:
        from org.eclipse.swt.SWT import SWT
        from org.eclipse.swt.graphics.ImageData import ImageData
        from org.eclipse.swt.graphics.ImageLoader import ImageLoader
        from org.eclipse.swt.widgets.Display import Display
        from org.microemu.device.DeviceFactory import DeviceFactory
        from org.microemu.device.swt.SwtDeviceDisplay import SwtDeviceDisplay
        from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
        target: Path = Paths.get(filename).toAbsolutePath().normalize()
        display: Display = Display.getDefault()
        loader: ImageLoader = ImageLoader()
        _java_listener_owner = self
        class _JavaListenerN66096(object):
            
            

            def run(self) -> None:
                from org.eclipse.swt.graphics.ImageData import ImageData
                from org.microemu.device.DeviceFactory import DeviceFactory
                from org.microemu.device.swt.SwtDeviceDisplay import SwtDeviceDisplay
                from org.microemu.device.swt.SwtMutableImage import SwtMutableImage
                device: SwtDeviceDisplay = DeviceFactory.getDevice().getDeviceDisplay()
                frame: SwtMutableImage = device.getDisplayImage()
                if frame is None or java_predicate(frame.image, "isDisposed"):
                    raise RuntimeError("No game frame available")
                loader.data = [frame.image.getImageData()]
        display.syncExec(_JavaListenerN66096()
            )
        Files.createDirectories(target.getParent())
        (getattr(loader, "save_j2_2", loader.save) if type(loader).__name__ == "ImageLoader" else loader.save)(str(target), SWT.IMAGE_PNG)
# from java.nio.file.Files import Files
# from java.nio.file.Path import Path
# from java.nio.file.Paths import Paths
# from org.eclipse.swt.SWT import SWT
# from org.eclipse.swt.graphics.ImageData import ImageData
# from org.eclipse.swt.graphics.ImageLoader import ImageLoader
# from org.eclipse.swt.widgets.Display import Display
# from org.microemu.device.DeviceFactory import DeviceFactory
# from org.microemu.device.swt.SwtDeviceDisplay import SwtDeviceDisplay
# from org.microemu.device.swt.SwtMutableImage import SwtMutableImage


