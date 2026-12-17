# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDGameJ2MEAnimationInterfaceFactoryResourceInitialization
extends ResourceInitialization

const jinterfaces_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization = " "
const jclassname_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization = "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization"

func jfields_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization():
    return self

func jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0():
    super.jinit_ResourceInitialization_0()
    self.jfields_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization()
    pass
    return self

func init_0():
    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory.createFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jget_DEFAULT_EARLY_IMAGE_ANIMATIONS()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory.new().jinit_TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

