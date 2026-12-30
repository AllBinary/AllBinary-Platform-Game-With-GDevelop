-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_J2MEGDGameStaticInitializer

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_initFeatureResources_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.callStatic "FeaturedAnimationInterfaceFactoryInterfaceFactory" "getInstance_0" #[]) "add_1" #[(<- JR.new "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" #[(<- JR.getStatic "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory" "DEFAULT_IMAGE_ANIMATIONS")])])
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_resourceInitializationArray : JV := (JR.arg jargs 0)
    let mut l_portion : JV := (JR.asI (JR.arg jargs 1))
    let _ <- JR.superInit "GDGameStaticInitializer" this #[l_resourceInitializationArray, l_portion]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "J2MEGDGameStaticInitializer",
    javaName := "org.allbinary.game.init.J2MEGDGameStaticInitializer",
    super := "GDGameStaticInitializer",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[],
    methods := #[
        ("initFeatureResources_0", #[], false, m_initFeatureResources_0), 
        ("jinit_2", #["ResourceInitializationArr", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_J2MEGDGameStaticInitializer


