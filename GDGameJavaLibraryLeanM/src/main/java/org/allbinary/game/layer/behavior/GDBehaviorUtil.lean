-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.behavior
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDBehaviorUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "PATHFINDING_BEHAVIOR_INDEX" (JR.asI (JV.int 0))
    JR.setField this "DRAGGABLE_BEHAVIOR_INDEX" (JR.asI (JV.int 1))
    JR.setField this "PHYSICS2_BEHAVIOR_INDEX" (JR.asI (JV.int 2))
    JR.setField this "TOPDOWNMOVEMENT_BEHAVIOR_INDEX" (JR.asI (<- JR.add (<- JR.getField this "PHYSICS2_BEHAVIOR_INDEX") (JV.int 1)))
    JR.setField this "SPRITEPROJECTION_BEHAVIOR_INDEX" (JR.asI (<- JR.add (<- JR.getField this "TOPDOWNMOVEMENT_BEHAVIOR_INDEX") (JV.int 1)))
    JR.setField this "MAX" (JR.asI (<- JR.add (<- JR.getField this "SPRITEPROJECTION_BEHAVIOR_INDEX") (JV.int 1)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDBehaviorUtil" "instance" (<- JR.new "GDBehaviorUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDBehaviorUtil" "instance")


def m_getInstance_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    if JR.truth (<- JR.eq l_index (<- JR.getField this "PATHFINDING_BEHAVIOR_INDEX")) then
        return (<- JR.callStatic "PathFindingBehavior" "getInstance_0" #[])
    else
        if JR.truth (<- JR.eq l_index (<- JR.getField this "DRAGGABLE_BEHAVIOR_INDEX")) then
            return (<- JR.callStatic "DraggableBehavior" "getInstance_0" #[])
        else
            throw (<- JR.new "RuntimeException" #[])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDBehaviorUtil",
    javaName := "org.allbinary.game.layer.behavior.GDBehaviorUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("PATHFINDING_BEHAVIOR_INDEX", (JV.int 0)), ("DRAGGABLE_BEHAVIOR_INDEX", (JV.int 0)), ("PHYSICS2_BEHAVIOR_INDEX", (JV.int 0)), ("TOPDOWNMOVEMENT_BEHAVIOR_INDEX", (JV.int 0)), ("SPRITEPROJECTION_BEHAVIOR_INDEX", (JV.int 0)), ("MAX", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getInstance_1", #["int"], false, m_getInstance_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDBehaviorUtil


