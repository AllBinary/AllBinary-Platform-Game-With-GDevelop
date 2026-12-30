-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "STRING" (JV.str "String")
    JR.setField this "NUMBER" (JV.str "Number")
    JR.setField this "BOOLEAN" (JV.str "Boolean")
    JR.setField this "STRUCTURE" (JV.str "Structure")
    JR.setField this "ARRAY" (JV.str "Array")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDTypeFactory" "instance" (<- JR.new "GDTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDTypeFactory" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "STRING") "compareTo_1" #[l_type]) (JV.int 0)) then
        return (<- JR.getField this "STRING")
    else
        if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "NUMBER") "compareTo_1" #[l_type]) (JV.int 0)) then
            return (<- JR.getField this "NUMBER")
        else
            if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "BOOLEAN") "compareTo_1" #[l_type]) (JV.int 0)) then
                return (<- JR.getField this "BOOLEAN")
            else
                if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "STRUCTURE") "compareTo_1" #[l_type]) (JV.int 0)) then
                    return (<- JR.getField this "STRUCTURE")
                else
                    if JR.truth (<- JR.eq (<- JR.call (<- JR.getField this "ARRAY") "compareTo_1" #[l_type]) (JV.int 0)) then
                        return (<- JR.getField this "ARRAY")
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")


def m_isPrimitive_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.getField this "STRING") l_type) then
        return (JV.bool true)
    else
        if JR.truth (<- JR.eq (<- JR.getField this "NUMBER") l_type) then
            return (JV.bool true)
        else
            if JR.truth (<- JR.eq (<- JR.getField this "BOOLEAN") l_type) then
                return (JV.bool true)
    return (JV.bool false)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDTypeFactory",
    javaName := "org.allbinary.gdevelop.json.GDTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("STRING", JV.null), ("NUMBER", JV.null), ("BOOLEAN", JV.null), ("STRUCTURE", JV.null), ("ARRAY", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("isPrimitive_1", #["String"], false, m_isPrimitive_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDTypeFactory


