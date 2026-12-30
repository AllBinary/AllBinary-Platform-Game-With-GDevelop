-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.json.event.builtin
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDIncludeConfigFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "INCLUDE_ALL" (JR.asI (JV.int 0))
    JR.setField this "INCLUDE_EVENTS_GROUP" (JR.asI (JV.int 1))
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDIncludeConfigFactory" "instance" (<- JR.new "GDIncludeConfigFactory" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDIncludeConfigFactory" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDIncludeConfigFactory",
    javaName := "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("INCLUDE_ALL", (JV.int 0)), ("INCLUDE_EVENTS_GROUP", (JV.int 0))],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDIncludeConfigFactory


