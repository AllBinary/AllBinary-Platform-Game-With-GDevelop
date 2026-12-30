// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDBehaviorMetadata

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "parameterFactory", jr.call_static("GDParameterFactory", "getInstance_0", []))
    jr.set_field(this, "conditionInstructionMetadataList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "actionInstructionMetadataList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "nameToConditionInstructionMetadataMap", jr.new("ABHashMap", []))
    jr.set_field(this, "nameToActionInstructionMetadataMap", jr.new("ABHashMap", []))
    jr.set_field(this, "nameToExpressionMetadataMap", jr.new("ABHashMap", []))
    jr.set_field(this, "nameToStrExpressionMetadataMap", jr.new("ABHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m22__addcondition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon] = jargs
        let l_name_with_namespace = case jr.truth(jr.call(jr.get_field(this, "extensionNamespace"), "isEmpty_0", [])) { True -> l_name False -> jr.concat(jr.get_field(this, "extensionNamespace"), l_name) }
        let l_instruction_metadata = jr.new("GDInstructionMetadata", [jr.get_field(this, "extensionNamespace"), l_name_with_namespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
        jr.call(jr.get_field(this, "conditionInstructionMetadataList"), "add_1", [l_instruction_metadata])
    l_instruction_metadata
}

fn c1_m23__addaction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon] = jargs
        let l_name_with_namespace = case jr.truth(jr.call(jr.get_field(this, "extensionNamespace"), "isEmpty_0", [])) { True -> l_name False -> jr.concat(jr.get_field(this, "extensionNamespace"), l_name) }
        let l_instruction_metadata = jr.new("GDInstructionMetadata", [jr.get_field(this, "extensionNamespace"), l_name_with_namespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
        jr.call(jr.get_field(this, "actionInstructionMetadataList"), "add_1", [l_instruction_metadata])
    l_instruction_metadata
}

fn c1_m24__addscopedcondition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon] = jargs
        let l_name_with_namespace = jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.call(this, "getName_0", [])]), "append_1", [jr.get_field(jr.call_static("GDPlatformExtension", "getInstance_0", []), "NAMESPACE_SEP")]), "append_1", [l_name]), "toString_0", [])
        let l_instruction_metadata = jr.new("GDInstructionMetadata", [jr.get_field(this, "extensionNamespace"), l_name_with_namespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
        jr.call(jr.get_field(this, "nameToConditionInstructionMetadataMap"), "put_2", [l_name_with_namespace, l_instruction_metadata])
    l_instruction_metadata
}

fn c1_m25__addscopedaction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon] = jargs
        let l_name_with_namespace = jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.call(this, "getName_0", [])]), "append_1", [jr.get_field(jr.call_static("GDPlatformExtension", "getInstance_0", []), "NAMESPACE_SEP")]), "append_1", [l_name]), "toString_0", [])
        let l_instruction_metadata = jr.new("GDInstructionMetadata", [jr.get_field(this, "extensionNamespace"), l_name_with_namespace, l_fullname, l_description, l_sentence, l_group, l_icon, l_smallicon])
        jr.call(jr.get_field(this, "nameToActionInstructionMetadataMap"), "put_2", [l_name_with_namespace, l_instruction_metadata])
    l_instruction_metadata
}

fn c1_m26__addexpression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_group, l_smallicon] = jargs
        let l_expression_metadata = jr.new("GDExpressionMetadata", [jr.get_field(jr.get_field(this, "parameterFactory"), "NUMBER"), jr.get_field(this, "extensionNamespace"), l_name, l_fullname, l_description, l_group, l_smallicon])
        jr.call(jr.get_field(this, "nameToExpressionMetadataMap"), "put_2", [l_name, l_expression_metadata])
    l_expression_metadata
}

fn c1_m27__addstrexpression(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_fullname, l_description, l_group, l_smallicon] = jargs
        let l_expression_metadata = jr.new("GDExpressionMetadata", [jr.get_field(jr.get_field(this, "parameterFactory"), "STRING"), jr.get_field(this, "extensionNamespace"), l_name, l_fullname, l_description, l_group, l_smallicon])
        jr.call(jr.get_field(this, "nameToStrExpressionMetadataMap"), "put_2", [l_name, l_expression_metadata])
    l_expression_metadata
}

fn c1_m28__addexpressionandconditionandaction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_name, l_fullname, l_description_subject, l_sentence_name, l_group, l_icon] = jargs
        let l_expression = case jr.truth(jr.eq(l_type, jr.get_field(jr.get_field(this, "parameterFactory"), "NUMBER"))) { True -> jr.call(this, "addExpression_5", [l_name, l_fullname, jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.get_static("GDBehaviorMetadata", "RETURN_")]), "append_1", [l_description_subject]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "PERIOD")]), "toString_0", []), l_group, l_icon]) False -> jr.call(this, "addStrExpression_5", [l_name, l_fullname, jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.get_static("GDBehaviorMetadata", "RETURN_")]), "append_1", [l_description_subject]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "PERIOD")]), "toString_0", []), l_group, l_icon]) }
        let l_condition_instruction_metadata = jr.call(this, "addScopedCondition_7", [l_name, l_fullname, jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.get_static("GDBehaviorMetadata", "COMPARE_")]), "append_1", [l_description_subject]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "PERIOD")]), "toString_0", []), l_sentence_name, l_group, l_icon, l_icon])
        let l_action_instruction_metadata = jr.call(this, "addScopedAction_7", [jr.concat(jr.JStr("Set"), l_name), l_fullname, jr.call(jr.call(jr.call(jr.call(jr.new("StringBuilder", []), "append_1", [jr.get_static("GDBehaviorMetadata", "COMPARE_")]), "append_1", [l_description_subject]), "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "PERIOD")]), "toString_0", []), l_sentence_name, l_group, l_icon, l_icon])
    jr.new("GDMultipleInstructionMetadata", [l_expression, l_condition_instruction_metadata, l_action_instruction_metadata])
}

fn c1_m29__getname(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(jr.get_field(this, "behavior"), "type")
}

fn c1_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_extension_namespace, l_name, l_fullname, l_default_name, l_description, l_group, l_icon24x24, l_class_name, l_behavior, l_behaviors_shared_data] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "extensionNamespace", l_extension_namespace)
        jr.set_field(this, "aname", l_name)
        jr.set_field(this, "fullname", l_fullname)
        jr.set_field(this, "defaultName", l_default_name)
        jr.set_field(this, "description", l_description)
        jr.set_field(this, "group", l_group)
        jr.set_field(this, "icon24x24", l_icon24x24)
        jr.set_field(this, "className", l_class_name)
        jr.set_field(this, "behavior", l_behavior)
        jr.set_field(this, "behaviorsSharedData", l_behaviors_shared_data)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDBehaviorMetadata",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDBehaviorMetadata",
        "Object",
        [],
        False,
        [#("commonSeps", jr.JNull), #("parameterFactory", jr.JNull), #("extensionNamespace", jr.JNull), #("aname", jr.JNull), #("fullname", jr.JNull), #("defaultName", jr.JNull), #("description", jr.JNull), #("group", jr.JNull), #("icon24x24", jr.JNull), #("className", jr.JNull), #("behavior", jr.JNull), #("behaviorsSharedData", jr.JNull), #("conditionInstructionMetadataList", jr.JNull), #("actionInstructionMetadataList", jr.JNull), #("nameToConditionInstructionMetadataMap", jr.JNull), #("nameToActionInstructionMetadataMap", jr.JNull), #("nameToExpressionMetadataMap", jr.JNull), #("nameToStrExpressionMetadataMap", jr.JNull)],
        [#("RETURN_", jr.JStr("Return ")), #("COMPARE_", jr.JStr("Compare "))],
        [
            jr.Method("addCondition_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m22__addcondition), 
            jr.Method("addAction_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m23__addaction), 
            jr.Method("addScopedCondition_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m24__addscopedcondition), 
            jr.Method("addScopedAction_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m25__addscopedaction), 
            jr.Method("addExpression_5", ["String", "String", "String", "String", "String"], False, c1_m26__addexpression), 
            jr.Method("addStrExpression_5", ["String", "String", "String", "String", "String"], False, c1_m27__addstrexpression), 
            jr.Method("addExpressionAndConditionAndAction_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m28__addexpressionandconditionandaction), 
            jr.Method("getName_0", [], False, c1_m29__getname), 
            jr.Method("jinit_10", ["String", "String", "String", "String", "String", "String", "String", "String", "GDProjectBehavior", "GDProjectBehaviorsSharedData"], False, c1_jinit21)],
        c1_jfields,
        c1_jclinit,
    )
}

