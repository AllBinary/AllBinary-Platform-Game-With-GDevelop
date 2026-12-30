-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDEventTypeFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "COMMENT" (JV.str "BuiltinCommonInstructions::Comment")
    JR.setField this "FOR_EACH" (JV.str "BuiltinCommonInstructions::ForEach")
    JR.setField this "FOR_EACH_CHILD" (JV.str "BuiltinCommonInstructions::ForEachChild")
    JR.setField this "GROUP" (JV.str "BuiltinCommonInstructions::Group")
    JR.setField this "LINK" (JV.str "BuiltinCommonInstructions::Link")
    JR.setField this "REPEAT" (JV.str "BuiltinCommonInstructions::Repeat")
    JR.setField this "STANDARD" (JV.str "BuiltinCommonInstructions::Standard")
    JR.setField this "WHILE" (JV.str "BuiltinCommonInstructions::While")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDEventTypeFactory" "instance" (<- JR.new "GDEventTypeFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDEventTypeFactory" "instance")


def m_get_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "COMMENT")]) (JV.int 0)) then
        return (<- JR.getField this "COMMENT")
    else
        if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "FOR_EACH")]) (JV.int 0)) then
            return (<- JR.getField this "FOR_EACH")
        else
            if JR.truth (<- JR.cor (<- JR.call (<- JR.getField this "FOR_EACH_CHILD") "equals_1" #[l_type]) (do pure (<- JR.call (JV.str "BuiltinCommonInstructions::ForEachChildVariable") "equals_1" #[l_type]))) then
                return (<- JR.getField this "FOR_EACH_CHILD")
            else
                if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "GROUP")]) (JV.int 0)) then
                    return (<- JR.getField this "GROUP")
                else
                    if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "LINK")]) (JV.int 0)) then
                        return (<- JR.getField this "LINK")
                    else
                        if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "REPEAT")]) (JV.int 0)) then
                            return (<- JR.getField this "REPEAT")
                        else
                            if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "STANDARD")]) (JV.int 0)) then
                                return (<- JR.getField this "STANDARD")
                            else
                                if JR.truth (<- JR.eq (<- JR.call l_type "compareTo_1" #[(<- JR.getField this "WHILE")]) (JV.int 0)) then
                                    return (<- JR.getField this "WHILE")
    return (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDEventTypeFactory",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDEventTypeFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("COMMENT", JV.null), ("FOR_EACH", JV.null), ("FOR_EACH_CHILD", JV.null), ("GROUP", JV.null), ("LINK", JV.null), ("REPEAT", JV.null), ("STANDARD", JV.null), ("WHILE", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("get_1", #["String"], false, m_get_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDEventTypeFactory


