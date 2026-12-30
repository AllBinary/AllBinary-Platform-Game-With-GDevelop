-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDExpressionMetadata

def jfields (this : JV) : JM JV := do
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "parameterFactory" (<- JR.callStatic "GDParameterFactory" "getInstance_0" #[])
    JR.setField this "parameterMetadataList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "helpPath" (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "EMPTY_STRING")
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addParameter_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_description : JV := (JR.arg jargs 1)
    let mut l_optionalObjectType : JV := (JR.arg jargs 2)
    let mut l_parameterIsOptional : JV := (JR.arg jargs 3)
    let mut l_supplementaryInformation : JV := (<- JR.cond ((<- JR.cor (<- JR.call (<- JR.getField this "parameterFactory") "isObject_1" #[l_type]) (do pure (<- JR.call (<- JR.getField this "parameterFactory") "isBehavior_1" #[l_type])))) (do pure ((<- JR.cond (<- JR.call l_optionalObjectType "isEmpty_0" #[]) (do pure (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")) (do pure (<- JR.concat (<- JR.getField this "extensionNamespace") l_optionalObjectType))))) (do pure l_optionalObjectType))
    let mut l_parameterMetadata : JV := (<- JR.new "GDParameterMetadata" #[l_type, l_supplementaryInformation, l_parameterIsOptional, l_description, (JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "parameterMetadataList") "add_1" #[l_parameterMetadata])
    return this


def m_addCodeOnlyParameter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_supplementaryInformation : JV := (JR.arg jargs 1)
    let mut l_parameterMetadata : JV := (<- JR.new "GDParameterMetadata" #[l_type, l_supplementaryInformation, (JV.bool false), (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING"), (JV.bool true)])
    let _ := (<- JR.call (<- JR.getField this "parameterMetadataList") "add_1" #[l_parameterMetadata])
    return this


def m_setHidden_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "shown" (JV.bool false)
    return this


def jinit_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_returnType : JV := (JR.arg jargs 0)
    let mut l_extensionNamespace : JV := (JR.arg jargs 1)
    let mut l_name : JV := (JR.arg jargs 2)
    let mut l_fullname : JV := (JR.arg jargs 3)
    let mut l_description : JV := (JR.arg jargs 4)
    let mut l_group : JV := (JR.arg jargs 5)
    let mut l_smallicon : JV := (JR.arg jargs 6)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "returnType" l_returnType
    JR.setField this "extensionNamespace" l_extensionNamespace
    JR.setField this "fullname" l_fullname
    JR.setField this "description" l_description
    JR.setField this "group" l_group
    JR.setField this "shown" (JV.bool true)
    JR.setField this "smallIconFilename" l_smallicon
    JR.setField this "isPrivate" (JV.bool false)
    pure this

initialize JR.registerClass {
    name := "GDExpressionMetadata",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("stringUtil", JV.null), ("parameterFactory", JV.null), ("returnType", JV.null), ("fullname", JV.null), ("description", JV.null), ("group", JV.null), ("smallIconFilename", JV.null), ("extensionNamespace", JV.null), ("isPrivate", (JV.bool false)), ("parameterMetadataList", JV.null), ("shown", (JV.bool false)), ("helpPath", JV.null)],
    statics := #[],
    methods := #[
        ("addParameter_4", #["String", "String", "String", "boolean"], false, m_addParameter_4), 
        ("addCodeOnlyParameter_2", #["String", "String"], false, m_addCodeOnlyParameter_2), 
        ("setHidden_0", #[], false, m_setHidden_0), 
        ("jinit_7", #["String", "String", "String", "String", "String", "String", "String"], false, jinit_7)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDExpressionMetadata


