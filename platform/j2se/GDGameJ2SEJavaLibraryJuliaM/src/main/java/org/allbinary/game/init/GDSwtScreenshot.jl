# Generated Code Do Not Modify
# package org.allbinary.game.init
# java-import java.nio.file.Files
# java-import java.nio.file.Path
# java-import java.nio.file.Paths
# java-import org.allbinary.game.layout.GDScreenshot
# java-import org.eclipse.swt.SWT
# java-import org.eclipse.swt.graphics.ImageData
# java-import org.eclipse.swt.graphics.ImageLoader
# java-import org.eclipse.swt.widgets.Display
# java-import org.microemu.device.DeviceFactory
# java-import org.microemu.device.swt.SwtDeviceDisplay
# java-import org.microemu.device.swt.SwtMutableImage

# extends GDScreenshot: Julia concrete types cannot be subclassed so the fields of the base class are repeated
mutable struct GDSwtScreenshot <: JObject
    GDSwtScreenshot() = new()
end


function initFieldsGDSwtScreenshot(this::GDSwtScreenshot)
    nothing
end

function initGDSwtScreenshot(this::GDSwtScreenshot)
    jInitBase(:GDScreenshot, this)
    initFieldsGDSwtScreenshot(this)
end

function newGDSwtScreenshot()
    this = GDSwtScreenshot()
    initGDSwtScreenshot(this)
    this
end


function save(this::GDSwtScreenshot, filename)
        local target = AllBinary.normalize(AllBinary.toAbsolutePath(AllBinary.get(Paths, filename)))
        local display = AllBinary.getDefault(Display)
        local loader = AllBinary.newImageLoader()
        AllBinary.syncExec(display, (let jObject = JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1()
    jObject.jmethod1 = function (jAnonThis)
                local device = (AllBinary.getDeviceDisplay(AllBinary.getDevice(DeviceFactory)))
                local frame = AllBinary.getDisplayImage(device)
                if frame === nothing || AllBinary.isDisposed(frame.image)
                    throw(jNewException("IllegalStateException", "No game frame available"))
                end
                loader.data = Any[AllBinary.getImageData(frame.image)]
        nothing
    end
    jAnonymousInit(jObject, :Runnable)
    jObject
end))
        AllBinary.createDirectories(Files, AllBinary.getParent(target))
        AllBinary.save(loader, AllBinary.toString(target), staticGet_IMAGE_PNG(SWT))
        nothing
end

# extends Runnable: Java anonymous class
mutable struct JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1 <: JObject
    jmethod1::Any
    JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1() = new()
end
function run(this::JAnonymous_org_allbinary_game_init_GDSwtScreenshot_1)
    this.jmethod1(this)
end

