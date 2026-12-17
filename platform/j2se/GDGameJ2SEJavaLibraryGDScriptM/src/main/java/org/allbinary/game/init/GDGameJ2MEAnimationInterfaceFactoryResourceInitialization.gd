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
    var featuredAnimationInterfaceFactoryInterfaceFactory = FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    featuredAnimationInterfaceFactoryInterfaceFactory.add_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jget_DEFAULT_IMAGE_ANIMATIONS()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    featuredAnimationInterfaceFactoryInterfaceFactory.add_1(GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

