-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDSceneGlobals

def jfields (this : JV) : JM JV := do
    JR.setField this "instructions" (<- JR.new "GDInstructionState" #[])
    JR.setField this "anyKeyProcessorArray" (<- JR.newArray "L" 1 #[(JV.int 1)])
    JR.setField this "inputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    JR.setField this "unmappedInputProcessorArray" (<- JR.newArray "L" 1 #[(<- JR.getField (<- JR.callStatic "InputFactory" "getInstance_0" #[]) "MAX")])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDSceneGlobals" "ACTIVE" (<- JR.new "ThreadLocal" #[])
    pure JV.null


def m_hasCurrent_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.ne (<- JR.call (<- JR.getStatic "GDSceneGlobals" "ACTIVE") "get_0" #[]) JV.null)


def m_deactivate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getStatic "GDSceneGlobals" "ACTIVE") "get_0" #[]) this) then
        let _ := (<- JR.call (<- JR.getStatic "GDSceneGlobals" "ACTIVE") "remove_0" #[])
        pure ()
    pure JV.null


def m_current_0 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_globals : JV := (<- JR.call (<- JR.getStatic "GDSceneGlobals" "ACTIVE") "get_0" #[])
    if JR.truth (<- JR.eq l_globals JV.null) then
        throw (<- JR.new "IllegalStateException" #[(JV.str "No active GDevelop scene")])
    return l_globals


def m_activate_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getStatic "GDSceneGlobals" "ACTIVE") "set_1" #[this])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDSceneGlobals",
    javaName := "org.allbinary.game.canvas.GDSceneGlobals",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("instructions", JV.null), ("anyKeyProcessorArray", JV.null), ("inputProcessorArray", JV.null), ("unmappedInputProcessorArray", JV.null)],
    statics := #[("ACTIVE", JV.null)],
    methods := #[
        ("hasCurrent_0", #[], true, m_hasCurrent_0), 
        ("deactivate_0", #[], false, m_deactivate_0), 
        ("current_0", #[], true, m_current_0), 
        ("activate_0", #[], false, m_activate_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSceneGlobals


namespace jclass_GDSceneGlobals_VariablePoint

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def jinit_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_x : JV := (JR.asD (JR.arg jargs 0))
    let mut l_y : JV := (JR.asD (JR.arg jargs 1))
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "X" (JR.asD l_x)
    JR.setField this "Y" (JR.asD l_y)
    pure this

initialize JR.registerClass {
    name := "GDSceneGlobals_VariablePoint",
    javaName := "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("X", (JV.double 0.0)), ("Y", (JV.double 0.0))],
    statics := #[],
    methods := #[
        ("jinit_2", #["double", "double"], false, jinit_2)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDSceneGlobals_VariablePoint


