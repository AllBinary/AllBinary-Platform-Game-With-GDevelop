-- Generated Code Do Not Modify
-- package org.allbinary.game.layout
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_OffsetBehavior

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "OffsetBehavior" "instance" (<- JR.new "OffsetBehavior" #[])
    pure JV.null


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getStatic "OffsetBehavior" "instance")


def m_PointX_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def m_PointY_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_value : JV := (JR.asI (JR.arg jargs 0))
    return (JR.asI l_value)


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "BaseOffsetBehavior" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "OffsetBehavior",
    javaName := "org.allbinary.game.layout.OffsetBehavior",
    super := "BaseOffsetBehavior",
    interfaces := #[],
    isInterface := false,
    fields := #[],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("PointX_1", #["int"], false, m_PointX_1), 
        ("PointY_1", #["int"], false, m_PointY_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_OffsetBehavior


