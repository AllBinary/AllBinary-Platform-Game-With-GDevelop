# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
extends BaseResourceAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory"
static var DEFAULT_EARLY_IMAGE_ANIMATIONS = "Early Image Animations"
static func jget_DEFAULT_EARLY_IMAGE_ANIMATIONS():
    return DEFAULT_EARLY_IMAGE_ANIMATIONS
static func jset_DEFAULT_EARLY_IMAGE_ANIMATIONS(value):
    DEFAULT_EARLY_IMAGE_ANIMATIONS = value
    return value

func jfields_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory():
    return self

func jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(name):
    super.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4(name, StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0(), StdUtil.getInstance_0().createHashtable_0())
    self.jfields_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    initImageCache_2(ImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initImageCache_2(imageCache, level):
    if isInitialized_0():
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.init_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) and features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) and (not features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL))):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isLoadingLevel_1(level):
    if (level == ResourceLoadingLevelFactory.getInstance_0().LOAD_EARLY.getLevel_0()):
        return true
    else:
        return super.isLoadingLevel_1(level)
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addRectangles_0():
    pass

