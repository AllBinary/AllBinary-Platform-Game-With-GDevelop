# Generated Code Do Not Modify
# package org.allbinary.game.init
class_name GDGameStaticInitializerFactory
extends BasicBuildGameInitializerFactory

const jinterfaces_GDGameStaticInitializerFactory = " "
const jclassname_GDGameStaticInitializerFactory = "org.allbinary.game.init.GDGameStaticInitializerFactory"
static var STATIC = null
static func jget_STATIC():
    jclinit_GDGameStaticInitializerFactory()
    return STATIC
static func jset_STATIC(value):
    jclinit_GDGameStaticInitializerFactory()
    STATIC = value
    return value

static var jclinitstate_GDGameStaticInitializerFactory = false
static func jclinit_GDGameStaticInitializerFactory():
    if jclinitstate_GDGameStaticInitializerFactory:
        return
    jclinitstate_GDGameStaticInitializerFactory = true
    STATIC = J2MEGDGameStaticInitializer.new().jinit_J2MEGDGameStaticInitializer_2([GDGameJ2MEEarlyResourceInitialization.new().jinit_GDGameJ2MEEarlyResourceInitialization_0(), GDGameResourceInitialization.new().jinit_GDGameResourceInitialization_0(), GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization.new().jinit_GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization_0(), GDGameJ2MEAnimationInterfaceFactoryResourceInitialization.new().jinit_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization_0()], 15)

func jfields_GDGameStaticInitializerFactory():
    return self

func jinit_GDGameStaticInitializerFactory_0():
    jclinit_GDGameStaticInitializerFactory()
    super.jinit_BasicBuildGameInitializerFactory_0()
    self.jfields_GDGameStaticInitializerFactory()
    return self

func getInstance_0():
    return GDGameStaticInitializerFactory.STATIC

