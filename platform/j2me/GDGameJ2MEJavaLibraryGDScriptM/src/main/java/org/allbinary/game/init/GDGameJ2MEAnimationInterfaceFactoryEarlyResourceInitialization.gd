# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization
extends ResourceInitialization

const jinterfaces_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = " "
const jclassname_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization = "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization"

func jfields_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization():
    return self

func jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0():
    super.jinit_ResourceInitialization_0()
    self.jfields_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization()
    pass
    return self

func init_0():
    var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    featuredAnimationInterfaceFactoryInterfaceFactory.add_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory.jget_DEFAULT_EARLY_IMAGE_ANIMATIONS()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    featuredAnimationInterfaceFactoryInterfaceFactory.add_1(GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameEarlyResourcesOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

