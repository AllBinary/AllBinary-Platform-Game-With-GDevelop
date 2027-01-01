// Generated Code Do Not Modify
// package org.allbinary.game.init

import "../../../../allbinary_java" for JObject, JException, JR, Exception, IllegalStateException
import "../../../../org/allbinary/game/layout/GDScreenshot" for GDScreenshot

class GDSwtScreenshot is GDScreenshot {
  javaClassName { "org.allbinary.game.init.GDSwtScreenshot" }

  static backend { GDScreenshot.backend }
  static backend=(v) { GDScreenshot.backend = v }

  initZeroes_GDSwtScreenshot() {
  }
  initFields_GDSwtScreenshot() {
  }

  construct new() {
    initZeroes_GDSwtScreenshot()
    super()
    initFields_GDSwtScreenshot()
  }
    

    save(filename) {
        var target = Paths.get(filename).toAbsolutePath().normalize()
        var display = Display.getDefault()
        var loader = ImageLoader.new()
        display.syncExec(GDSwtScreenshot_GDSwtScreenshot_Anon_save_1.new(loader))
        Files.createDirectories(target.getParent())
        loader.save(JR.objectString(target), SWT.IMAGE_PNG)
    }
}

import "../../../../java/nio/file/Files" for Files
import "../../../../java/nio/file/Paths" for Paths
import "../../../../org/eclipse/swt/SWT" for SWT
import "../../../../org/eclipse/swt/graphics/ImageLoader" for ImageLoader
import "../../../../org/eclipse/swt/widgets/Display" for Display
import "../../../../org/microemu/device/DeviceFactory" for DeviceFactory

class GDSwtScreenshot_GDSwtScreenshot_Anon_save_1 is JObject {
  javaClassName { "org.allbinary.game.init.GDSwtScreenshot_GDSwtScreenshot_Anon_save_1" }

  loader { _loader }
  loader=(value) { _loader = value }

  initZeroes_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1() {
    _loader = null
  }
  initFields_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1() {
            
  }
        
        construct new(loader) {
    initZeroes_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1()
        super()
        initFields_GDSwtScreenshot_GDSwtScreenshot_Anon_save_1()
            _loader = loader
        }
        

        run() {
            var device = DeviceFactory.getDevice().getDeviceDisplay()
            var frame = device.getDisplayImage()
            if (((frame == null) || frame.image.isDisposed())) {
                Fiber.abort(JR.exception("IllegalStateException", "No game frame available"))
            }
            _loader.data = [frame.image.getImageData()]
        }
}

