-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDMultipleInstructionMetadata

def jfields (this : JV) : JM JV := do
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addParameter_4 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_label : JV := (JR.arg jargs 1)
    let mut l_optionalObjectType : JV := (JR.arg jargs 2)
    let mut l_parameterIsOptional : JV := (JR.arg jargs 3)
    let _ := (<- JR.call (<- JR.getField this "expression") "addParameter_4" #[l_type, l_label, l_optionalObjectType, l_parameterIsOptional])
    let _ := (<- JR.call (<- JR.getField this "conditionInstructionMetadata") "addParameter_4" #[l_type, l_label, l_optionalObjectType, l_parameterIsOptional])
    let _ := (<- JR.call (<- JR.getField this "actionInstructionMetadata") "addParameter_4" #[l_type, l_label, l_optionalObjectType, l_parameterIsOptional])
    return this


def m_useStandardParameters_1 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let _ := (<- JR.call (<- JR.getField this "conditionInstructionMetadata") "useStandardRelationalOperatorParameters_1" #[l_type])
    let _ := (<- JR.call (<- JR.getField this "actionInstructionMetadata") "useStandardOperatorParameters_1" #[l_type])
    return this


def jinit_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_expression : JV := (JR.arg jargs 0)
    let mut l_conditionInstructionMetadata : JV := (JR.arg jargs 1)
    let mut l_actionInstructionMetadata : JV := (JR.arg jargs 2)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "expression" l_expression
    JR.setField this "conditionInstructionMetadata" l_conditionInstructionMetadata
    JR.setField this "actionInstructionMetadata" l_actionInstructionMetadata
    pure this

initialize JR.registerClass {
    name := "GDMultipleInstructionMetadata",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDMultipleInstructionMetadata",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("expression", JV.null), ("conditionInstructionMetadata", JV.null), ("actionInstructionMetadata", JV.null)],
    statics := #[],
    methods := #[
        ("addParameter_4", #["String", "String", "String", "boolean"], false, m_addParameter_4), 
        ("useStandardParameters_1", #["String"], false, m_useStandardParameters_1), 
        ("jinit_3", #["GDExpressionMetadata", "GDInstructionMetadata", "GDInstructionMetadata"], false, jinit_3)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDMultipleInstructionMetadata


