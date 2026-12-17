# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name J2MEGDGameStaticInitializer
extends GDGameStaticInitializer

const jinterfaces_J2MEGDGameStaticInitializer = " "
const jclassname_J2MEGDGameStaticInitializer = "org.allbinary.game.init.J2MEGDGameStaticInitializer"

func jfields_J2MEGDGameStaticInitializer():
    return self

func jinit_J2MEGDGameStaticInitializer_2(resourceInitializationArray, portion):
    super.jinit_GDGameStaticInitializer_2(resourceInitializationArray, portion)
    self.jfields_J2MEGDGameStaticInitializer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initFeatureResources_0():
    FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().add_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.new().jinit_GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory_1(GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory.jget_DEFAULT_IMAGE_ANIMATIONS()))
    if JThrowable.any_pending and JThrowable.pending != null: return

