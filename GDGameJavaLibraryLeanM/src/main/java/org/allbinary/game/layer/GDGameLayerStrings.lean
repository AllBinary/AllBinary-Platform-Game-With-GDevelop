-- Generated Code Do Not Modify
-- package org.allbinary.game.layer
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDGameLayerStrings

def jfields (this : JV) : JM JV := do
    JR.setField this "ADD_FORCE_AL" (JV.str "AddForceUsingPolarCoordinates")
    JR.setField this "LENGTH" (JV.str "length: ")
    JR.setField this "MULTIPLE_TIMES" (JV.str "Attempting to add to cache more than 1 time: ")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDGameLayerStrings" "instance" (<- JR.new "GDGameLayerStrings" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDGameLayerStrings" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDGameLayerStrings",
    javaName := "org.allbinary.game.layer.GDGameLayerStrings",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("ADD_FORCE_AL", JV.null), ("LENGTH", JV.null), ("MULTIPLE_TIMES", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDGameLayerStrings


