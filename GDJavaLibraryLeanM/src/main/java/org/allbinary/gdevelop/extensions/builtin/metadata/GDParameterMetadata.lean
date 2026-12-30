-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDParameterMetadata

def jfields (this : JV) : JM JV := do
    JR.setField this "longDescription" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "defaultValue" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    JR.setField this "name" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_setLongDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_longDescription : JV := (JR.arg jargs 0)
    JR.setField this "longDescription" l_longDescription
    return this


def m_setDefaultValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultValue : JV := (JR.arg jargs 0)
    JR.setField this "defaultValue" l_defaultValue
    return this


def jinit_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_supplementaryInformation : JV := (JR.arg jargs 1)
    let mut l_optional : JV := (JR.arg jargs 2)
    let mut l_description : JV := (JR.arg jargs 3)
    let mut l_codeOnly : JV := (JR.arg jargs 4)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "type" l_type
    JR.setField this "supplementaryInformation" l_supplementaryInformation
    JR.setField this "optional" l_optional
    JR.setField this "description" l_description
    JR.setField this "codeOnly" l_codeOnly
    pure this

initialize JR.registerClass {
    name := "GDParameterMetadata",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("type", JV.null), ("supplementaryInformation", JV.null), ("optional", (JV.bool false)), ("description", JV.null), ("codeOnly", (JV.bool false)), ("longDescription", JV.null), ("defaultValue", JV.null), ("name", JV.null)],
    statics := #[],
    methods := #[
        ("setLongDescription_1", #["String"], false, m_setLongDescription_1), 
        ("setDefaultValue_1", #["String"], false, m_setDefaultValue_1), 
        ("jinit_5", #["String", "String", "boolean", "String", "boolean"], false, jinit_5)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDParameterMetadata


