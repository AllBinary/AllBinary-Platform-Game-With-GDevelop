# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory
extends GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory

const jinterfaces_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = " "
const jclassname_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory = "org.allbinary.animation.image.GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory"

func jfields_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory():
    return self

func jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0():
    super.jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1("OpenGL Image Animations")
    self.jfields_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory()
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

