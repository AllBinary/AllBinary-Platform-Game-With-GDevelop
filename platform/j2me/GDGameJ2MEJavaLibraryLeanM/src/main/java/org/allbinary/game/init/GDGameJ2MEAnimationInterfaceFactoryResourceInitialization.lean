-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "add_1" #[(<- JR.callStatic "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory" "createFactory_0" #[])])
    let _ := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "add_1" #[(<- JR.new "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" #[(<- JR.getStatic "GDGameEarlyResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" "DEFAULT_EARLY_IMAGE_ANIMATIONS")])])
    let _ := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "add_1" #[(<- JR.new "TouchButtonResourceOpenGLESAnimationInterfaceFactoryInterfaceFactory" #[])])
    let _ := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "add_1" #[(<- JR.new "GDGameOpenGLESImageBasedAnimationInterfaceFactoryInterfaceFactory" #[])])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "ResourceInitialization" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization",
    javaName := "org.allbinary.game.init.GDGameJ2MEAnimationInterfaceFactoryResourceInitialization",
    super := "ResourceInitialization",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameJ2MEAnimationInterfaceFactoryResourceInitialization


