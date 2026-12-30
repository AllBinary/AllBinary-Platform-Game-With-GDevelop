-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDVariableNameUtil

def jfields (this : JV) : JM JV := do
    JR.setField this "NOT_FOUND" (<- JR.getField (<- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDVariableNameUtil" "instance" (<- JR.new "GDVariableNameUtil" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDVariableNameUtil" "instance")


def m_convert_2_int_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.asI (JR.arg jargs 0))
    let mut l_value : JV := (JR.arg jargs 1)
    return (JR.asI (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "intValue_0" #[])) (do pure l_old)))


def m_convert_2_long_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.asJ (JR.arg jargs 0))
    let mut l_value : JV := (JR.arg jargs 1)
    return (JR.asJ (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "longValue_0" #[])) (do pure l_old)))


def m_convert_2_float_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.asF (JR.arg jargs 0))
    let mut l_value : JV := (JR.arg jargs 1)
    return (JR.asF (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "floatValue_0" #[])) (do pure l_old)))


def m_convert_2_double_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.asD (JR.arg jargs 0))
    let mut l_value : JV := (JR.arg jargs 1)
    return (JR.asD (<- JR.cond (<- JR.instanceOf l_value "Number") (do pure (<- JR.call (l_value) "doubleValue_0" #[])) (do pure l_old)))


def m_convert_2_boolean_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return (<- JR.cond (<- JR.instanceOf l_value "Boolean") (do pure (<- JR.call (l_value) "booleanValue_0" #[])) (do pure l_old))


def m_arrayValue_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_current : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    if JR.truth (<- JR.cand (<- JR.ne l_value JV.null) (do pure (<- JR.eq (<- JR.call l_current "getClass_0" #[]) (<- JR.call l_value "getClass_0" #[])))) then
        return l_value
    return l_current


def m_convert_2_String_Any (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_old : JV := (JR.arg jargs 0)
    let mut l_value : JV := (JR.arg jargs 1)
    return (<- JR.call l_value "toString_0" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDVariableNameUtil",
    javaName := "org.allbinary.game.canvas.GDVariableNameUtil",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("NOT_FOUND", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("convert_2", #["int", "Any"], false, m_convert_2_int_Any), 
        ("convert_2", #["long", "Any"], false, m_convert_2_long_Any), 
        ("convert_2", #["float", "Any"], false, m_convert_2_float_Any), 
        ("convert_2", #["double", "Any"], false, m_convert_2_double_Any), 
        ("convert_2", #["boolean", "Any"], false, m_convert_2_boolean_Any), 
        ("arrayValue_2", #["T", "Any"], false, m_arrayValue_2), 
        ("convert_2", #["String", "Any"], false, m_convert_2_String_Any), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDVariableNameUtil


