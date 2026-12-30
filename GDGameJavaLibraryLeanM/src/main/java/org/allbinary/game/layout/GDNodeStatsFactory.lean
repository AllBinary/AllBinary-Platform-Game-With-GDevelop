-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDNodeStatsFactory

def jfields (this : JV) : JM JV := do
    JR.setField this "callCountGDNodeStats" (<- JR.new "CallCountGDNodeStats" #[])
    JR.setField this "callStackGDNodeStats" (<- JR.new "CallStackGDNodeStats" #[])
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GDNodeStatsFactory" "instance" (<- JR.new "BaseGDNodeStats" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "GDNodeStatsFactory" "instance")


def m_reset_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ := (<- JR.call (<- JR.getField this "callCountGDNodeStats") "reset_0" #[])
    let _ := (<- JR.call (<- JR.getField this "callStackGDNodeStats") "reset_0" #[])
    pure JV.null


def m_push_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_index : JV := (JR.asI (JR.arg jargs 0))
    let mut l_name : JV := (JR.asI (JR.arg jargs 1))
    let _ := (<- JR.call (<- JR.getField this "callCountGDNodeStats") "push_2" #[l_index, l_name])
    let _ := (<- JR.call (<- JR.getField this "callStackGDNodeStats") "push_2" #[l_index, l_name])
    pure JV.null


def m_log_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_stringBuilder : JV := (JR.arg jargs 0)
    let mut l_anyType : JV := (JR.arg jargs 1)
    let _ := (<- JR.call (<- JR.getField this "callCountGDNodeStats") "log_1" #[l_stringBuilder])
    let _ := (<- JR.call (<- JR.getField this "callStackGDNodeStats") "log_2" #[l_stringBuilder, l_anyType])
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseGDNodeStats" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDNodeStatsFactory",
    javaName := "org.allbinary.game.layout.GDNodeStatsFactory",
    super := "BaseGDNodeStats",
    interfaces := #[],
    isInterface := false,
    fields := #[("callCountGDNodeStats", JV.null), ("callStackGDNodeStats", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("reset_0", #[], false, m_reset_0), 
        ("push_2", #["int", "int"], false, m_push_2), 
        ("log_2", #["StringMaker", "Any"], false, m_log_2), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDNodeStatsFactory


