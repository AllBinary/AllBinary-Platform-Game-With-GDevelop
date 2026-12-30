-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExtraInformation

def jfields (this : JV) : JM JV := do
    JR.setField this "type" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setManipulatedType_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    JR.setField this "type" l_type
    pure JV.null


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    pure this

initialize JR.registerClass {
    name := "GDExtraInformation",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null)],
    statics := #[],
    methods := #[
        ("setManipulatedType_1", #["String"], false, m_setManipulatedType_1), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExtraInformation


