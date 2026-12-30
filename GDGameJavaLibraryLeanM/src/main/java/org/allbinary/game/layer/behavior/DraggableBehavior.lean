-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.behavior
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DraggableBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "DraggableBehavior" "instance" (<- JR.new "DraggableBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "DraggableBehavior" "instance")


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphics : JV := (JR.arg jargs 2)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DraggableBehavior",
    javaName := "org.allbinary.game.layer.behavior.DraggableBehavior",
    super := "GDBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_3", #["BasicArrayList", "int", "Graphics"], false, m_process_3), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DraggableBehavior


