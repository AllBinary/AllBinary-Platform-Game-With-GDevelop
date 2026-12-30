-- Generated Code Do Not Modify
-- package org.allbinary.gdevelop.extensions.builtin.metadata
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GDBehaviorMetadata

def jfields (this : JV) : JM JV := do
    JR.setField this "commonSeps" (<- JR.callStatic "CommonSeps" "getInstance_0" #[])
    JR.setField this "parameterFactory" (<- JR.callStatic "GDParameterFactory" "getInstance_0" #[])
    JR.setField this "conditionInstructionMetadataList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "actionInstructionMetadataList" (<- JR.new "BasicArrayListD" #[])
    JR.setField this "nameToConditionInstructionMetadataMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "nameToActionInstructionMetadataMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "nameToExpressionMetadataMap" (<- JR.new "ABHashMap" #[])
    JR.setField this "nameToStrExpressionMetadataMap" (<- JR.new "ABHashMap" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_addCondition_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_sentence : JV := (JR.arg jargs 3)
    let mut l_group : JV := (JR.arg jargs 4)
    let mut l_icon : JV := (JR.arg jargs 5)
    let mut l_smallicon : JV := (JR.arg jargs 6)
    let mut l_nameWithNamespace : JV := (<- JR.cond (<- JR.call (<- JR.getField this "extensionNamespace") "isEmpty_0" #[]) (do pure l_name) (do pure (<- JR.concat (<- JR.getField this "extensionNamespace") l_name)))
    let mut l_instructionMetadata : JV := (<- JR.new "GDInstructionMetadata" #[(<- JR.getField this "extensionNamespace"), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "conditionInstructionMetadataList") "add_1" #[l_instructionMetadata])
    return l_instructionMetadata


def m_addAction_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_sentence : JV := (JR.arg jargs 3)
    let mut l_group : JV := (JR.arg jargs 4)
    let mut l_icon : JV := (JR.arg jargs 5)
    let mut l_smallicon : JV := (JR.arg jargs 6)
    let mut l_nameWithNamespace : JV := (<- JR.cond (<- JR.call (<- JR.getField this "extensionNamespace") "isEmpty_0" #[]) (do pure l_name) (do pure (<- JR.concat (<- JR.getField this "extensionNamespace") l_name)))
    let mut l_instructionMetadata : JV := (<- JR.new "GDInstructionMetadata" #[(<- JR.getField this "extensionNamespace"), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "actionInstructionMetadataList") "add_1" #[l_instructionMetadata])
    return l_instructionMetadata


def m_addScopedCondition_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_sentence : JV := (JR.arg jargs 3)
    let mut l_group : JV := (JR.arg jargs 4)
    let mut l_icon : JV := (JR.arg jargs 5)
    let mut l_smallicon : JV := (JR.arg jargs 6)
    let mut l_nameWithNamespace : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.call this "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "GDPlatformExtension" "getInstance_0" #[]) "NAMESPACE_SEP")]) "append_1" #[l_name]) "toString_0" #[])
    let mut l_instructionMetadata : JV := (<- JR.new "GDInstructionMetadata" #[(<- JR.getField this "extensionNamespace"), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "nameToConditionInstructionMetadataMap") "put_2" #[l_nameWithNamespace, l_instructionMetadata])
    return l_instructionMetadata


def m_addScopedAction_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_sentence : JV := (JR.arg jargs 3)
    let mut l_group : JV := (JR.arg jargs 4)
    let mut l_icon : JV := (JR.arg jargs 5)
    let mut l_smallicon : JV := (JR.arg jargs 6)
    let mut l_nameWithNamespace : JV := (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.call this "getName_0" #[])]) "append_1" #[(<- JR.getField (<- JR.callStatic "GDPlatformExtension" "getInstance_0" #[]) "NAMESPACE_SEP")]) "append_1" #[l_name]) "toString_0" #[])
    let mut l_instructionMetadata : JV := (<- JR.new "GDInstructionMetadata" #[(<- JR.getField this "extensionNamespace"), l_nameWithNamespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "nameToActionInstructionMetadataMap") "put_2" #[l_nameWithNamespace, l_instructionMetadata])
    return l_instructionMetadata


def m_addExpression_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_group : JV := (JR.arg jargs 3)
    let mut l_smallicon : JV := (JR.arg jargs 4)
    let mut l_expressionMetadata : JV := (<- JR.new "GDExpressionMetadata" #[(<- JR.getField (<- JR.getField this "parameterFactory") "NUMBER"), (<- JR.getField this "extensionNamespace"), l_name, l_fullname, l_description, l_group, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "nameToExpressionMetadataMap") "put_2" #[l_name, l_expressionMetadata])
    return l_expressionMetadata


def m_addStrExpression_5 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_name : JV := (JR.arg jargs 0)
    let mut l_fullname : JV := (JR.arg jargs 1)
    let mut l_description : JV := (JR.arg jargs 2)
    let mut l_group : JV := (JR.arg jargs 3)
    let mut l_smallicon : JV := (JR.arg jargs 4)
    let mut l_expressionMetadata : JV := (<- JR.new "GDExpressionMetadata" #[(<- JR.getField (<- JR.getField this "parameterFactory") "STRING"), (<- JR.getField this "extensionNamespace"), l_name, l_fullname, l_description, l_group, l_smallicon])
    let _ := (<- JR.call (<- JR.getField this "nameToStrExpressionMetadataMap") "put_2" #[l_name, l_expressionMetadata])
    return l_expressionMetadata


def m_addExpressionAndConditionAndAction_7 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_type : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_fullname : JV := (JR.arg jargs 2)
    let mut l_descriptionSubject : JV := (JR.arg jargs 3)
    let mut l_sentenceName : JV := (JR.arg jargs 4)
    let mut l_group : JV := (JR.arg jargs 5)
    let mut l_icon : JV := (JR.arg jargs 6)
    let mut l_expression : JV := (<- JR.cond ((<- JR.eq l_type (<- JR.getField (<- JR.getField this "parameterFactory") "NUMBER"))) (do pure (<- JR.call this "addExpression_5" #[l_name, l_fullname, (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.getStatic "GDBehaviorMetadata" "RETURN_")]) "append_1" #[l_descriptionSubject]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "PERIOD")]) "toString_0" #[]), l_group, l_icon])) (do pure (<- JR.call this "addStrExpression_5" #[l_name, l_fullname, (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.getStatic "GDBehaviorMetadata" "RETURN_")]) "append_1" #[l_descriptionSubject]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "PERIOD")]) "toString_0" #[]), l_group, l_icon])))
    let mut l_conditionInstructionMetadata : JV := (<- JR.call this "addScopedCondition_7" #[l_name, l_fullname, (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.getStatic "GDBehaviorMetadata" "COMPARE_")]) "append_1" #[l_descriptionSubject]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "PERIOD")]) "toString_0" #[]), l_sentenceName, l_group, l_icon, l_icon])
    let mut l_actionInstructionMetadata : JV := (<- JR.call this "addScopedAction_7" #[(<- JR.concat (JV.str "Set") l_name), l_fullname, (<- JR.call (<- JR.call (<- JR.call (<- JR.call (<- JR.new "StringBuilder" #[]) "append_1" #[(<- JR.getStatic "GDBehaviorMetadata" "COMPARE_")]) "append_1" #[l_descriptionSubject]) "append_1" #[(<- JR.getField (<- JR.getField this "commonSeps") "PERIOD")]) "toString_0" #[]), l_sentenceName, l_group, l_icon, l_icon])
    return (<- JR.new "GDMultipleInstructionMetadata" #[l_expression, l_conditionInstructionMetadata, l_actionInstructionMetadata])


def m_getName_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (<- JR.getField (<- JR.getField this "behavior") "type")


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_extensionNamespace : JV := (JR.arg jargs 0)
    let mut l_name : JV := (JR.arg jargs 1)
    let mut l_fullname : JV := (JR.arg jargs 2)
    let mut l_defaultName : JV := (JR.arg jargs 3)
    let mut l_description : JV := (JR.arg jargs 4)
    let mut l_group : JV := (JR.arg jargs 5)
    let mut l_icon24x24 : JV := (JR.arg jargs 6)
    let mut l_className : JV := (JR.arg jargs 7)
    let mut l_behavior : JV := (JR.arg jargs 8)
    let mut l_behaviorsSharedData : JV := (JR.arg jargs 9)
    let _ <- JR.superInit "Object" this #[]
    let _ <- jfields this
    JR.setField this "extensionNamespace" l_extensionNamespace
    JR.setField this "aname" l_name
    JR.setField this "fullname" l_fullname
    JR.setField this "defaultName" l_defaultName
    JR.setField this "description" l_description
    JR.setField this "group" l_group
    JR.setField this "icon24x24" l_icon24x24
    JR.setField this "className" l_className
    JR.setField this "behavior" l_behavior
    JR.setField this "behaviorsSharedData" l_behaviorsSharedData
    pure this

initialize JR.registerClass {
    name := "GDBehaviorMetadata",
    javaName := "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata",
    super := "Object",
    interfaces := #[],
    isInterface := false,
    fields := #[("commonSeps", JV.null), ("parameterFactory", JV.null), ("extensionNamespace", JV.null), ("aname", JV.null), ("fullname", JV.null), ("defaultName", JV.null), ("description", JV.null), ("group", JV.null), ("icon24x24", JV.null), ("className", JV.null), ("behavior", JV.null), ("behaviorsSharedData", JV.null), ("conditionInstructionMetadataList", JV.null), ("actionInstructionMetadataList", JV.null), ("nameToConditionInstructionMetadataMap", JV.null), ("nameToActionInstructionMetadataMap", JV.null), ("nameToExpressionMetadataMap", JV.null), ("nameToStrExpressionMetadataMap", JV.null)],
    statics := #[("RETURN_", (JV.str "Return ")), ("COMPARE_", (JV.str "Compare "))],
    methods := #[
        ("addCondition_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_addCondition_7), 
        ("addAction_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_addAction_7), 
        ("addScopedCondition_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_addScopedCondition_7), 
        ("addScopedAction_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_addScopedAction_7), 
        ("addExpression_5", #["String", "String", "String", "String", "String"], false, m_addExpression_5), 
        ("addStrExpression_5", #["String", "String", "String", "String", "String"], false, m_addStrExpression_5), 
        ("addExpressionAndConditionAndAction_7", #["String", "String", "String", "String", "String", "String", "String"], false, m_addExpressionAndConditionAndAction_7), 
        ("getName_0", #[], false, m_getName_0), 
        ("jinit_10", #["String", "String", "String", "String", "String", "String", "String", "String", "GDProjectBehavior", "GDProjectBehaviorsSharedData"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GDBehaviorMetadata


