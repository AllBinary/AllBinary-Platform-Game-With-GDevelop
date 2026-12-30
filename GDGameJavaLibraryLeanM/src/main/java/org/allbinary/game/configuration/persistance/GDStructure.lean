-- Generated Code Do Not Modify
-- package org.allbinary.game.configuration.persistance
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDStructure

def jfields (this : JV) : JM JV := do
    JR.setField this "Size" (JR.asI (JV.int (-1)))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDStructure" "instance" (<- JR.new "GDStructure" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDStructure" "instance")


def m_getJSONType_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def m_toJSONAsString_0 (this : JV) (jargs : Array JV) : JM JV := do
    throw (<- JR.new "RuntimeException" #[])


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDStructure",
    javaName := "org.allbinary.game.configuration.persistance.GDStructure",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("Size", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("getJSONType_0", #[], false, m_getJSONType_0), 
        ("toJSONAsString_0", #[], false, m_toJSONAsString_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDStructure


