-- Generated Code Do Not Modify
-- package org.allbinary.game.layer.behavior
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_DestroyOutsideBehavior

def jfields (this : JV) : JM JV := do
    JR.setField this "gdUtil" (<- JR.callStatic "GDUtil" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_process_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphics : JV := (JR.arg jargs 2)
    return (<- JR.call this "process_4" #[l_gameLayerList, l_index, l_graphics, (JV.int 0)])


def m_process_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphics : JV := (JR.arg jargs 2)
    let mut l_border : JV := (JR.asD (JR.arg jargs 3))
    return (<- JR.call this "process_6" #[l_gameLayerList, l_index, l_graphics, l_border, (<- JR.call this "SceneWindowWidth_0" #[]), (<- JR.call this "SceneWindowHeight_0" #[])])


def m_process_6 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gameLayerList : JV := (JR.arg jargs 0)
    let mut l_index : JV := (JR.asI (JR.arg jargs 1))
    let mut l_graphics : JV := (JR.arg jargs 2)
    let mut l_border : JV := (JR.asD (JR.arg jargs 3))
    let mut l_sceneWidth : JV := (JR.asI (JR.arg jargs 4))
    let mut l_sceneHeight : JV := (JR.asI (JR.arg jargs 5))
    let mut l_gameLayer : JV := (<- JR.call l_gameLayerList "get_1" #[l_index])
    let mut l_gdObject : JV := (<- JR.getField l_gameLayer "gdObject")
    if JR.truth (<- JR.eq l_gdObject JV.null) then
        return (JV.bool false)
    if JR.truth (<- JR.gt (JR.toD (<- JR.getField l_gdObject "xP")) (<- JR.add (JR.toD (<- JR.add l_sceneWidth (<- JR.call l_gdObject "Width_1" #[l_graphics]))) l_border)) then
        return (JV.bool true)
    if JR.truth (<- JR.gt (JR.toD (<- JR.getField l_gdObject "yP")) (<- JR.add (JR.toD (<- JR.add l_sceneHeight (<- JR.call l_gdObject "Height_1" #[l_graphics]))) l_border)) then
        return (JV.bool true)
    if JR.truth (<- JR.lt (JR.toD (<- JR.add (<- JR.getField l_gdObject "yP") (<- JR.call l_gdObject "Height_1" #[l_graphics]))) (JR.neg l_border)) then
        return (JV.bool true)
    if JR.truth (<- JR.lt (JR.toD (<- JR.add (<- JR.getField l_gdObject "xP") (<- JR.call l_gdObject "Width_1" #[l_graphics]))) (JR.neg l_border)) then
        return (JV.bool true)
    return (JV.bool false)


def m_SceneWindowWidth_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "gdUtil") "SceneWindowWidth_0" #[]))


def m_SceneWindowHeight_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (JR.asI (<- JR.call (<- JR.getField this "gdUtil") "SceneWindowHeight_0" #[]))


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "GDBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "DestroyOutsideBehavior",
    javaName := "org.allbinary.game.layer.behavior.DestroyOutsideBehavior",
    super := "GDBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[("gdUtil", JV.null)],
    statics := #[],
    methods := #[
        ("process_3", #["BasicArrayList", "int", "Graphics"], false, m_process_3), 
        ("process_4", #["BasicArrayList", "int", "Graphics", "double"], false, m_process_4), 
        ("process_6", #["BasicArrayList", "int", "Graphics", "double", "int", "int"], false, m_process_6), 
        ("SceneWindowWidth_0", #[], false, m_SceneWindowWidth_0), 
        ("SceneWindowHeight_0", #[], false, m_SceneWindowHeight_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_DestroyOutsideBehavior


