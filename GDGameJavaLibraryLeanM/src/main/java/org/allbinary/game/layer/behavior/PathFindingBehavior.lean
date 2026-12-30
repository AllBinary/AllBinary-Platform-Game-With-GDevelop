-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.behavior
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_PathFindingBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "PathFindingBehavior" "instance" (<- JR.new "PathFindingBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "PathFindingBehavior" "instance")


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphics : JV := (JR.arg jargs 2)
    let mut l_gameLayer : JV := (<- JR.call l_gameLayerList "get_1" #[l_index])
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    if JR.truth (<- JR.eq l_gdObject JV.null) then
        return (JV.bool false)
    return (JV.bool false)


def m_setTarget_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_sourceGameLayer : JV := (JR.arg jargs 0)
    let mut l_targetGameLayer : JV := (JR.arg jargs 1)
    let mut l_x : JV := (JR.asI (JR.arg jargs 2))
    let mut l_y : JV := (JR.asI (JR.arg jargs 3))
    let _ := (<- JR.call l_targetGameLayer "setAllBinaryGameLayerManager_1" #[(<- JR.getField l_sourceGameLayer "allBinaryGameLayerManagerP")])
    let mut l_pathFindingLayerInterface : JV := (l_sourceGameLayer)
    let _ := (<- JR.call l_pathFindingLayerInterface "setTarget_1" #[l_targetGameLayer])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "PathFindingBehavior",
    javaName := "org.allbinary.game.layer.behavior.PathFindingBehavior",
    super := "GDBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("process_3", #["BasicArrayList", "int", "Graphics"], false, m_process_3), 
        ("setTarget_4", #["GDGameLayer", "GDGameLayer", "int", "int"], false, m_setTarget_4), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_PathFindingBehavior


