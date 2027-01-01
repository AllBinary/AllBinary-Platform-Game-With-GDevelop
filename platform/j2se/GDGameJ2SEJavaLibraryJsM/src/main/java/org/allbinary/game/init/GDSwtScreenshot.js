/* Generated Code Do Not Modify */
import { Object } from '../../../../java/lang/Object.js';
import { IllegalStateException } from '../../../../java/lang/IllegalStateException.js';
import { Files } from '../../../../java/nio/file/Files.js';
//not GWT import const Path
import { Paths } from '../../../../java/nio/file/Paths.js';
//not GWT import const Paths
import { GDScreenshot } from '../../../../org/allbinary/game/layout/GDScreenshot.js';
//not GWT import const GDScreenshot
import { SWT } from '../../../../org/eclipse/swt/SWT.js';
//not GWT import const ImageData
import { ImageLoader } from '../../../../org/eclipse/swt/graphics/ImageLoader.js';
//not GWT import const ImageLoader
import { Display } from '../../../../org/eclipse/swt/widgets/Display.js';
//not GWT import const Display
import { DeviceFactory } from '../../../../org/microemu/device/DeviceFactory.js';
//not GWT import const SwtMutableImage
//Current folder imports from return types, extended types, and scope (deduplicated)
export class GDSwtScreenshot extends GDScreenshot {
    //@Throws(Exception.constructor)
    save(filename) {
        let target = Paths.get(filename).toAbsolutePath().normalize();
        ;
        let display = Display.getDefault();
        ;
        let loader = new ImageLoader();
        ;
        display.syncExec(new class extends Object {
            run() {
                let device = DeviceFactory.getDevice().getDeviceDisplay();
                ;
                let frame = device.getDisplayImage();
                ;
                if (frame ==
                    null
                    || frame.image.isDisposed()) {
                    throw new IllegalStateException("No game frame available");
                }
                loader.data = [
                    frame.image.getImageData()
                ];
            }
        }());
        Files.createDirectories(target.getParent());
        loader.save(target.toString(), SWT.IMAGE_PNG);
    }
}
