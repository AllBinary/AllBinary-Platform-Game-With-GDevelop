import "./allbinary_java" for JR
import "./desktop-bindings" for DesktopBindings
import "./desktop-class-index" for DesktopClasses
import "./java/lang/ClassLoader" for ClassLoader
JR.desktop = DesktopBindings
JR.classResolver = DesktopClasses
JR.systemLoader = ClassLoader.getSystemClassLoader()
import "./org/microemu/app/ui/swt/SwtDeviceComponentFastPath" for SwtDeviceComponentFastPath
SwtDeviceComponentFastPath.install()
import "./org/eclipse/swt/graphics/GCAlphaBlendFastPath" for GCAlphaBlendFastPath
GCAlphaBlendFastPath.install()
import "./org/eclipse/swt/graphics/GCDrawFastPath" for GCDrawFastPath
GCDrawFastPath.install()
import "./org/eclipse/swt/graphics/ImageInitNativeFastPath" for ImageInitNativeFastPath
ImageInitNativeFastPath.install()
import "./org/microemu/device/swt/SwtDisplayGraphicsFastPath" for SwtDisplayGraphicsFastPath
SwtDisplayGraphicsFastPath.install()
import "./org/eclipse/swt/widgets/SynchronizerFastPath" for SynchronizerFastPath
SynchronizerFastPath.install()
import "./org/allbinary/TsUtilFastPath" for TsUtilFastPath
TsUtilFastPath.install()
import "./org/microemu/app/NativeBareMain" for NativeBareMain
NativeBareMain.main([])
