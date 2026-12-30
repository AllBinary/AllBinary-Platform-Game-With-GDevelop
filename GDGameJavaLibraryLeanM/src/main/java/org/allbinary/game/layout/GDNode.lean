-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNode

def jfields (this : JV) : JM JV := do
    JR.setField this "logUtil" (<- JR.callStatic "LogUtil" "getInstance_0" #[])
    JR.setField this "commonStrings" (<- JR.callStatic "CommonStrings" "getInstance_0" #[])
    JR.setField this "nodeStatsFactory" (<- JR.callStatic "GDNodeStatsFactory" "getInstance_0" #[])
    JR.setField this "currentRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "currentRunnable" (<- JR.callStatic "NullRunnable" "getInstance_0" #[])
    pure JV.null


def m_process_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JV.bool true)


def m_processExtensionParams_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_objecArray : JV := (JR.arg jargs 0)
    let mut l_intArray : JV := (JR.arg jargs 1)
    let mut l_longArray : JV := (JR.arg jargs 2)
    let mut l_floatArray : JV := (JR.arg jargs 3)
    return (JV.bool true)


def m_processStats_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 2), (<- JR.getField this "name")])
    pure JV.null


def m_processStatsE_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 3), (<- JR.getField this "name")])
    pure JV.null


def m_processReleased_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call this "processReleasedStats_0" #[])
    return (JV.bool true)


def m_processReleasedStats_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 4), (<- JR.getField this "name")])
    pure JV.null


def m_processGameKey_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEvent : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_processReleased_1_GameKeyEvent (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameKeyEvent : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_processKeyAsInteger_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyAsInteger : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_processReleased_1_Integer (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_keyAsInteger : JV := (JR.arg jargs 0)
    return (JV.bool false)


def m_processMotion_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (JV.bool false)


def m_processScrolling_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    return (JV.bool false)


def m_processMotionStats_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 5), (<- JR.getField this "name")])
    pure JV.null


def m_processIndex_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    return (JV.bool false)


def m_processIndexStats_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 6), (<- JR.getField this "name")])
    pure JV.null


def m_processEnd_0 (this : JV) (jargs : Array JV) : JM JV := do
    pure JV.null


def m_processIndexEnd_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_createIndex : JV := (JR.asI (JR.arg jargs 1))
    pure JV.null


def m_processEndStats_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 7), (<- JR.getField this "name")])
    pure JV.null


def m_processCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (JV.bool true) then
        throw (<- JR.new "RuntimeException" #[])
    return (JV.bool true)


def m_processCreateWithGDObject_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    if JR.truth (JV.bool true) then
        throw (<- JR.new "RuntimeException" #[])
    return (JV.bool true)


def m_processCreateByName_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_createString : JV := (JR.arg jargs 1)
    let mut l_createIndex : JV := (JR.asI (JR.arg jargs 2))
    if JR.truth (JV.bool true) then
        throw (<- JR.new "RuntimeException" #[])
    return (JV.bool true)


def m_processCreateGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    if JR.truth (JV.bool true) then
        throw (<- JR.new "RuntimeException" #[])
    return (JV.bool true)


def m_processCreateStats_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 10), (<- JR.getField this "name")])
    pure JV.null


def m_processReleasedStats_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 11), (<- JR.getField this "name")])
    pure JV.null


def m_processGD_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (<- JR.call this "processGDStats_1" #[l_gameLayerArray])
    return (JV.bool false)


def m_processGDStats_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "nodeStatsFactory") "push_2" #[(JV.int 14), (<- JR.getField this "name")])
    pure JV.null


def m_processGDGameLayer_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayer : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_processGDObject_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_x : JV := (JR.asI (JR.arg jargs 1))
    let mut l_y : JV := (JR.asI (JR.arg jargs 2))
    throw (<- JR.new "RuntimeException" #[])


def m_processSub_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_processMotionSub_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_motionGestureEvent : JV := (JR.arg jargs 0)
    let mut l_lastMotionGestureInput : JV := (JR.arg jargs 1)
    throw (<- JR.new "RuntimeException" #[])


def m_processArraySub_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerArray : JV := (JR.arg jargs 0)
    throw (<- JR.new "RuntimeException" #[])


def m_processC_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_getReturnValue_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asJ (JR.toJ (<- JR.getField this "name")))


def jinit_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.asI (JR.arg jargs 0))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "name" (JR.asI l_name)
    let _ := (<- JR.call this "init_0" #[])
    pure this

initialize JR.registerClass {
    name := "GDNode",
    javaName := "org.allbinary.game.layout.GDNode",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("logUtil", JV.null), ("commonStrings", JV.null), ("nodeStatsFactory", JV.null), ("currentRunnable", JV.null), ("matchedForElse", (JV.bool false)), ("name", (JV.int 0))],
    statics := #[],
    methods := #[
        ("init_0", #[], false, m_init_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("process_0", #[], false, m_process_0), 
        ("processExtensionParams_4", #["AnyArr", "intArr", "longArr", "floatArr"], false, m_processExtensionParams_4), 
        ("processStats_0", #[], false, m_processStats_0), 
        ("processStatsE_0", #[], false, m_processStatsE_0), 
        ("processReleased_0", #[], false, m_processReleased_0), 
        ("processReleasedStats_0", #[], false, m_processReleasedStats_0), 
        ("processGameKey_1", #["GameKeyEvent"], false, m_processGameKey_1), 
        ("processReleased_1", #["GameKeyEvent"], false, m_processReleased_1_GameKeyEvent), 
        ("processKeyAsInteger_1", #["Integer"], false, m_processKeyAsInteger_1), 
        ("processReleased_1", #["Integer"], false, m_processReleased_1_Integer), 
        ("processMotion_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotion_2), 
        ("processScrolling_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processScrolling_2), 
        ("processMotionStats_1", #["MotionGestureEvent"], false, m_processMotionStats_1), 
        ("processIndex_1", #["int"], false, m_processIndex_1), 
        ("processIndexStats_1", #["int"], false, m_processIndexStats_1), 
        ("processEnd_0", #[], false, m_processEnd_0), 
        ("processIndexEnd_2", #["int", "int"], false, m_processIndexEnd_2), 
        ("processEndStats_0", #[], false, m_processEndStats_0), 
        ("processCreate_0", #[], false, m_processCreate_0), 
        ("processCreateWithGDObject_1", #["GDObject"], false, m_processCreateWithGDObject_1), 
        ("processCreateByName_3", #["GDObject", "String", "int"], false, m_processCreateByName_3), 
        ("processCreateGD_1", #["GDGameLayerArr"], false, m_processCreateGD_1), 
        ("processCreateStats_1", #["GDObject"], false, m_processCreateStats_1), 
        ("processReleasedStats_1", #["GDObject"], false, m_processReleasedStats_1), 
        ("processGD_1", #["GDGameLayerArr"], false, m_processGD_1), 
        ("processGDStats_1", #["GDGameLayerArr"], false, m_processGDStats_1), 
        ("processGDGameLayer_3", #["GDGameLayer", "int", "int"], false, m_processGDGameLayer_3), 
        ("processGDObject_3", #["GDObject", "int", "int"], false, m_processGDObject_3), 
        ("processSub_0", #[], false, m_processSub_0), 
        ("processMotionSub_2", #["MotionGestureEvent", "MotionGestureInput"], false, m_processMotionSub_2), 
        ("processArraySub_1", #["GDGameLayerArr"], false, m_processArraySub_1), 
        ("processC_0", #[], false, m_processC_0), 
        ("getReturnValue_0", #[], false, m_getReturnValue_0), 
        ("getName_0", #[], false, m_getName_0), 
        ("jinit_1", #["int"], false, jinit_1)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNode


