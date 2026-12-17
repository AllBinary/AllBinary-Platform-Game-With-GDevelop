# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory
extends BaseResourceAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory"
static var DEFAULT_IMAGE_ANIMATIONS = "Image Animations"
static func jget_DEFAULT_IMAGE_ANIMATIONS():
    return DEFAULT_IMAGE_ANIMATIONS
static func jset_DEFAULT_IMAGE_ANIMATIONS(value):
    DEFAULT_IMAGE_ANIMATIONS = value
    return value

func jfields_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory():
    return self

func jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name):
    super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0())
    self.jfields_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    initImageCache_2(ImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initImageCache_2(imageCache, level):
    if isInitialized_0():
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var portion = 120
    var loadingString = (J.jstrs(toString_0()) + J.jstrs(" Loading: "))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var index = 0
    var progressCanvas = ProgressCanvasFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jtemp4 = index
    index = J.jint(index + 1)
    progressCanvas.addNormalPortion_2(portion, (J.jstrs(loadingString) + J.jstr(jtemp4)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addRectangles_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jtemp5 = index
    index = J.jint(index + 1)
    progressCanvas.addNormalPortion_2(portion, (J.jstrs(loadingString) + J.jstr(jtemp5)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.init_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isLoadingLevel_1(level):
    if ((level > 0) and (level < (((int(Integer.MAX_VALUE - 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        return true
    else:
        return super.isLoadingLevel_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) and features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addRectangles_0():
    pass

