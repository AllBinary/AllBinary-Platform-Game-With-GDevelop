-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.special
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_TempGameLayerUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "gameLayerArray" (<- JR.newArray "L" 1 #[(JV.int 5)])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "TempGameLayerUtil" "instance" (<- JR.new "TempGameLayerUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "TempGameLayerUtil" "instance")


def m_clear_0 (this : JV) (jargs : Array JV) : JM JV := do
    if true then
        let mut l_index : JV := (JR.asI (JV.int 0))
        repeat
            if !(JR.truth (<- JR.lt l_index (JV.int 5))) then break
            JR.aset (<- JR.getField this "gameLayerArray") l_index JV.null
            l_index := (JR.inc l_index)
            pure ()
        pure ()
    pure JV.null


def m_clear2_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "clear_0" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "TempGameLayerUtil",
    javaName := "org.allbinary.game.layer.special.TempGameLayerUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("gameLayerArray", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("clear_0", #[], false, m_clear_0), 
        ("clear2_0", #[], false, m_clear2_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_TempGameLayerUtil


