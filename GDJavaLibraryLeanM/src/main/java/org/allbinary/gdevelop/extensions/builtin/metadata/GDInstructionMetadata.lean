-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDInstructionMetadata

def jfields (this : JV) : JM JV := do
    JR.setField this "parameterFactory" (<- JR.callStatic "GDParameterFactory" "getInstance_0" #[])
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "stringUtil" (<- JR.callStatic "StringUtil" "getInstance_0" #[])
    JR.setField this "codeExtraInformation" (<- JR.new "GDExtraInformation" #[])
    JR.setField this "parameterList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "usageComplexity" (JR.asI (JV.int 5))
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
    let _ := (<- JR.call (<- JR.getField this "parameterList") "add_1" #[l_parameterMetadata])
    return this


def m_addCodeOnlyParameter_2 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_supplementaryInformation : JV := (JR.arg jargs 1)
    let mut l_parameterMetadata : JV := (<- JR.new "GDParameterMetadata" #[l_type, l_supplementaryInformation, (JV.bool false), (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING"), (JV.bool false)])
    let _ := (<- JR.call (<- JR.getField this "parameterList") "add_1" #[l_parameterMetadata])
    return this


def m_useStandardRelationalOperatorParameters_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "codeExtraInformation") "setManipulatedType_1" #[l_type])
    let _ := (<- JR.call this "addParameter_4" #[(<- JR.getField (<- JR.getField this "parameterFactory") "RELATIONAL_OPERATOR"), (JV.str "Sign of the test"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING"), (JV.bool false)])
    let _ := (<- JR.call this "addParameter_4" #[(<- JR.cond (<- JR.eq l_type (<- JR.getField (<- JR.getField this "parameterFactory") "NUMBER")) (do pure (<- JR.getField (<- JR.getField this "parameterFactory") "EXPRESSION")) (do pure l_type)), (JV.str "Value to compare"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING"), (JV.bool false)])
    let mut l_operatorParamIndex : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 2)))
    let mut l_valueParamIndex : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 1)))
    if JR.truth (<- JR.cor (<- JR.getField this "objectInstruction") (do pure (<- JR.getField this "behaviorInstruction"))) then
        let mut l_stringBuilder : JV := (<- JR.new "StringBuilder" #[])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField this "sentence")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_OF_PARAM0_")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_operatorParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_valueParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        JR.setField this "sentence" (<- JR.call l_stringBuilder "toString_0" #[])
        pure ()
    else
        let mut l_stringBuilder : JV := (<- JR.new "StringBuilder" #[])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField this "sentence")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_operatorParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_valueParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        JR.setField this "sentence" (<- JR.call l_stringBuilder "toString_0" #[])
        pure ()
    return this


def m_setParameterLongDescription_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_longDescription : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 0)) then
        let mut l_gdParameterMetadata : JV := (<- JR.call (<- JR.getField this "parameterList") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 1))])
        let _ := (<- JR.call l_gdParameterMetadata "setLongDescription_1" #[l_longDescription])
        pure ()
    return this


def m_setDefaultValue_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_defaultValue : JV := (JR.arg jargs 0)
    if JR.truth (<- JR.gt (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 0)) then
        let mut l_gdParameterMetadata : JV := (<- JR.call (<- JR.getField this "parameterList") "get_1" #[(<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 1))])
        let _ := (<- JR.call l_gdParameterMetadata "setDefaultValue_1" #[l_defaultValue])
        pure ()
    return this


def m_setHidden_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "hidden" (JV.bool true)
    return this


def m_useStandardOperatorParameters_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "codeExtraInformation") "setManipulatedType_1" #[l_type])
    let _ := (<- JR.call this "addParameter_4" #[(<- JR.getField (<- JR.getField this "parameterFactory") "OPERATOR"), (JV.str "Modification's sign"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING"), (JV.bool false)])
    let _ := (<- JR.call this "addParameter_4" #[(<- JR.cond (<- JR.eq l_type (<- JR.getField (<- JR.getField this "parameterFactory") "NUMBER")) (do pure (<- JR.getField (<- JR.getField this "parameterFactory") "EXPRESSION")) (do pure l_type)), (JV.str "Value"), (<- JR.getField (<- JR.callStatic "StringUtil" "getInstance_0" #[]) "NULL_STRING"), (JV.bool false)])
    let mut l_operatorParamIndex : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 2)))
    let mut l_valueParamIndex : JV := (JR.asI (<- JR.sub (<- JR.call (<- JR.getField this "parameterList") "size_0" #[]) (JV.int 1)))
    if JR.truth (<- JR.cor (<- JR.getField this "objectInstruction") (do pure (<- JR.getField this "behaviorInstruction"))) then
        let mut l_stringBuilder : JV := (<- JR.new "StringBuilder" #[])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str "Change ")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField this "sentence")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str " of _PARAM0_: ")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_operatorParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_valueParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        JR.setField this "sentence" (<- JR.call l_stringBuilder "toString_0" #[])
        pure ()
    else
        let mut l_stringBuilder : JV := (<- JR.new "StringBuilder" #[])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str "Change ")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField this "sentence")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(JV.str ": ")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_operatorParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "SPACE")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getStatic "GDInstructionMetadata" "_PARAM")])
        let _ := (<- JR.call l_stringBuilder "append_1" #[l_valueParamIndex])
        let _ := (<- JR.call l_stringBuilder "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "UNDERSCORE")])
        JR.setField this "sentence" (<- JR.call l_stringBuilder "toString_0" #[])
        pure ()
    return this


def m_markAsSimple_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "usageComplexity" (JR.asI (JV.int 2))
    return this


def m_markAsAdvanced_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "usageComplexity" (JR.asI (JV.int 7))
    return this


def m_markAsComplex_0 (this : JV) (jargs : Array JV) : JM JV := do
    JR.setField this "usageComplexity" (JR.asI (JV.int 9))
    return this


def jinit_8 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_extensionNamespace : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_fullname : JV := (JR.arg jargs 2)
    let mut l_description : JV := (JR.arg jargs 3)
    let mut l_sentence : JV := (JR.arg jargs 4)
    let mut l_group : JV := (JR.arg jargs 5)
    let mut l_icon : JV := (JR.arg jargs 6)
    let mut l_smallIcon : JV := (JR.arg jargs 7)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "extensionNamespace" l_extensionNamespace
    JR.setField this "name" l_name
    JR.setField this "fullname" l_fullname
    JR.setField this "description" l_description
    JR.setField this "sentence" l_sentence
    JR.setField this "group" l_group
    JR.setField this "icon" l_icon
    JR.setField this "smallIcon" l_smallIcon
    JR.setField this "helpPath" (<- JR.getField (<- JR.getField this "stringUtil") "EMPTY_STRING")
    JR.setField this "canHaveSubInstructions" (JV.bool false)
    JR.setField this "hidden" (JV.bool false)
    JR.setField this "isPrivate" (JV.bool false)
    JR.setField this "objectInstruction" (JV.bool false)
    JR.setField this "behaviorInstruction" (JV.bool false)
    pure this

initialize JR.registerClass {
    name := "GDInstructionMetadata",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("parameterFactory", JV.null), ("commonSeps", JV.null), ("stringUtil", JV.null), ("name", JV.null), ("fullname", JV.null), ("description", JV.null), ("sentence", JV.null), ("group", JV.null), ("icon", JV.null), ("smallIcon", JV.null), ("extensionNamespace", JV.null), ("helpPath", JV.null), ("canHaveSubInstructions", (JV.bool false)), ("isPrivate", (JV.bool false)), ("objectInstruction", (JV.bool false)), ("behaviorInstruction", (JV.bool false)), ("codeExtraInformation", JV.null), ("parameterList", JV.null), ("hidden", (JV.bool false)), ("usageComplexity", (JV.int 0))],
    statics := #[("_PARAM", (JV.str "_PARAM")), ("_OF_PARAM0_", (JV.str " of _PARAM0_ "))],
    methods := #[
        ("addParameter_4", #["String", "String", "String", "boolean"], false, m_addParameter_4), 
        ("addCodeOnlyParameter_2", #["String", "String"], false, m_addCodeOnlyParameter_2), 
        ("useStandardRelationalOperatorParameters_1", #["String"], false, m_useStandardRelationalOperatorParameters_1), 
        ("setParameterLongDescription_1", #["String"], false, m_setParameterLongDescription_1), 
        ("setDefaultValue_1", #["String"], false, m_setDefaultValue_1), 
        ("setHidden_0", #[], false, m_setHidden_0), 
        ("useStandardOperatorParameters_1", #["String"], false, m_useStandardOperatorParameters_1), 
        ("markAsSimple_0", #[], false, m_markAsSimple_0), 
        ("markAsAdvanced_0", #[], false, m_markAsAdvanced_0), 
        ("markAsComplex_0", #[], false, m_markAsComplex_0), 
        ("jinit_8", #["String", "String", "String", "String", "String", "String", "String", "String"], false, jinit_8)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDInstructionMetadata


