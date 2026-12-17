# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
extends GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"

func jfields_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory():
    return self

func jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0():
    super.jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1("Early OpenGL Image Animations")
    self.jfields_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(level):
    super.initImageCache_2(OpenGLImageCacheFactory.getInstance_0(), level)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isFeature_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_GRAPHICS) and features.isFeature_1(GraphicsFeatureFactory.getInstance_0().IMAGE_TO_ARRAY_GRAPHICS)) and features.isDefault_1(OpenGLFeatureFactory.getInstance_0().OPENGL)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

