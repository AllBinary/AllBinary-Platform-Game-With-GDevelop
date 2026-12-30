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


def m_initKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_portion : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.callSuper "GDGameStaticInitializer" this "initKey_1" #[l_portion])
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_abeClientInformation : JV := (JR.arg jargs 0)
    let mut l_commandListener : JV := (JR.arg jargs 1)
    let mut l_level : JV := (JR.asI (JR.arg jargs 2))
    let _ := (<- JR.callSuper "GDGameStaticInitializer" this "init_3" #[l_abeClientInformation, l_commandListener, l_level])
    if JR.truth (<- JR.call this "isPlatformGameInitialized_0" #[]) then
        return JV.null
    let _ := (<- JR.call this "setPlatformGameInitialized_1" #[(JV.bool true)])
    let _ := (<- JR.call (<- JR.callStatic "ProgressCanvasFactory" "getInstance_0" #[]) "addNormalPortion_2" #[(JV.int 50), (JV.str "Game Options")])
    let _ := (<- JR.call (<- JR.new "GDGameGameFeatures" #[]) "init_0" #[])
    pure JV.null


def m_setPlatformGameInitialized_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_platformGameInitialized : JV := (JR.arg jargs 0)
    JR.setField this "platformGameInitialized" l_platformGameInitialized
    pure JV.null


def m_isPlatformGameInitialized_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField this "platformGameInitialized")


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
    fields := #[("platformGameInitialized", (JV.bool false))],
    statics := #[],
    methods := #[
        ("initKey_1", #["int"], false, m_initKey_1), 
        ("init_3", #["AbeClientInformationInterface", "CommandListener", "int"], false, m_init_3), 
        ("setPlatformGameInitialized_1", #["boolean"], false, m_setPlatformGameInitialized_1), 
        ("isPlatformGameInitialized_0", #[], false, m_isPlatformGameInitialized_0), 
        ("jinit_2", #["ResourceInitializationArr", "int"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_J2MEGDGameStaticInitializer


