-- Generated Code Do Not Modify
-- package org.allbinary.game.init
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameStaticInitializerFactory

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameStaticInitializerFactory" "STATIC" (<- JR.new "J2MEGDGameStaticInitializer" #[(<- JR.arrayOf "L" #[(<- JR.new "GDGameJ2MEEarlyResourceInitialization" #[]), (<- JR.new "GDGameResourceInitialization" #[]), (<- JR.new "GDGameJ2MEAnimationInterfaceFactoryEarlyResourceInitialization" #[]), (<- JR.new "GDGameJ2MEAnimationInterfaceFactoryResourceInitialization" #[])]), (JV.int 15)])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGameStaticInitializerFactory" "STATIC")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BasicBuildGameInitializerFactory" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameStaticInitializerFactory",
    javaName := "org.allbinary.game.init.GDGameStaticInitializerFactory",
    super := "BasicBuildGameInitializerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("STATIC", JV.null)],
    methods := #[
        ("getInstance_0", #[], false, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameStaticInitializerFactory


