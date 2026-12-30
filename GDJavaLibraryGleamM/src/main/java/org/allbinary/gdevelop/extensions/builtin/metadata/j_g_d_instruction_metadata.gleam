// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDInstructionMetadata

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "parameterFactory", jr.call_static("GDParameterFactory", "getInstance_0", []))
    jr.set_field(this, "commonSeps", jr.call_static("CommonSeps", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "codeExtraInformation", jr.new("GDExtraInformation", []))
    jr.set_field(this, "parameterList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "usageComplexity", jr.as_i(jr.JInt(5)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m24__addparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_description, l_optional_object_type, l_parameter_is_optional] = jargs
        let l_supplementary_information = case jr.truth(case jr.truth(jr.call(jr.get_field(this, "parameterFactory"), "isObject_1", [l_type])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "parameterFactory"), "isBehavior_1", [l_type]) }) { True -> case jr.truth(jr.call(l_optional_object_type, "isEmpty_0", [])) { True -> jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING") False -> jr.concat(jr.get_field(this, "extensionNamespace"), l_optional_object_type) } False -> l_optional_object_type }
        let l_parameter_metadata = jr.new("GDParameterMetadata", [l_type, l_supplementary_information, l_parameter_is_optional, l_description, jr.JBool(False)])
        jr.call(jr.get_field(this, "parameterList"), "add_1", [l_parameter_metadata])
    this
}

fn c1_m25__addcodeonlyparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_supplementary_information] = jargs
        let l_parameter_metadata = jr.new("GDParameterMetadata", [l_type, l_supplementary_information, jr.JBool(False), jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JBool(False)])
        jr.call(jr.get_field(this, "parameterList"), "add_1", [l_parameter_metadata])
    this
}

fn c1_m26__usestandardrelationaloperatorparameters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.call(jr.get_field(this, "codeExtraInformation"), "setManipulatedType_1", [l_type])
        jr.call(this, "addParameter_4", [jr.get_field(jr.get_field(this, "parameterFactory"), "RELATIONAL_OPERATOR"), jr.JStr("Sign of the test"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"), jr.JBool(False)])
        jr.call(this, "addParameter_4", [case jr.truth(jr.eq(l_type, jr.get_field(jr.get_field(this, "parameterFactory"), "NUMBER"))) { True -> jr.get_field(jr.get_field(this, "parameterFactory"), "EXPRESSION") False -> l_type }, jr.JStr("Value to compare"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"), jr.JBool(False)])
        let l_operator_param_index = jr.as_i(jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(2)))
        let l_value_param_index = jr.as_i(jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(1)))
        case jr.truth(case jr.truth(jr.get_field(this, "objectInstruction")) { True -> jr.JBool(True) False -> jr.get_field(this, "behaviorInstruction") }) {
            True -> {
            let l_string_builder = jr.new("StringBuilder", [])
            jr.call(l_string_builder, "append_1", [jr.get_field(this, "sentence")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_OF_PARAM0_")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_operator_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_value_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.set_field(this, "sentence", jr.call(l_string_builder, "toString_0", []))
            Nil
        }
            False -> {
            let l_string_builder = jr.new("StringBuilder", [])
            jr.call(l_string_builder, "append_1", [jr.get_field(this, "sentence")])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_operator_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_value_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.set_field(this, "sentence", jr.call(l_string_builder, "toString_0", []))
            Nil
        }
        }
    this
}

fn c1_m27__setparameterlongdescription(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_long_description] = jargs
        case jr.truth(jr.gt(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_gd_parameter_metadata = jr.call(jr.get_field(this, "parameterList"), "get_1", [jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(1))])
            jr.call(l_gd_parameter_metadata, "setLongDescription_1", [l_long_description])
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_m28__setdefaultvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_default_value] = jargs
        case jr.truth(jr.gt(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_gd_parameter_metadata = jr.call(jr.get_field(this, "parameterList"), "get_1", [jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(1))])
            jr.call(l_gd_parameter_metadata, "setDefaultValue_1", [l_default_value])
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_m29__sethidden(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "hidden", jr.JBool(True))
    this
}

fn c1_m30__usestandardoperatorparameters(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.call(jr.get_field(this, "codeExtraInformation"), "setManipulatedType_1", [l_type])
        jr.call(this, "addParameter_4", [jr.get_field(jr.get_field(this, "parameterFactory"), "OPERATOR"), jr.JStr("Modification's sign"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"), jr.JBool(False)])
        jr.call(this, "addParameter_4", [case jr.truth(jr.eq(l_type, jr.get_field(jr.get_field(this, "parameterFactory"), "NUMBER"))) { True -> jr.get_field(jr.get_field(this, "parameterFactory"), "EXPRESSION") False -> l_type }, jr.JStr("Value"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"), jr.JBool(False)])
        let l_operator_param_index = jr.as_i(jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(2)))
        let l_value_param_index = jr.as_i(jr.sub(jr.call(jr.get_field(this, "parameterList"), "size_0", []), jr.JInt(1)))
        case jr.truth(case jr.truth(jr.get_field(this, "objectInstruction")) { True -> jr.JBool(True) False -> jr.get_field(this, "behaviorInstruction") }) {
            True -> {
            let l_string_builder = jr.new("StringBuilder", [])
            jr.call(l_string_builder, "append_1", [jr.JStr("Change ")])
            jr.call(l_string_builder, "append_1", [jr.get_field(this, "sentence")])
            jr.call(l_string_builder, "append_1", [jr.JStr(" of _PARAM0_: ")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_operator_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_value_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.set_field(this, "sentence", jr.call(l_string_builder, "toString_0", []))
            Nil
        }
            False -> {
            let l_string_builder = jr.new("StringBuilder", [])
            jr.call(l_string_builder, "append_1", [jr.JStr("Change ")])
            jr.call(l_string_builder, "append_1", [jr.get_field(this, "sentence")])
            jr.call(l_string_builder, "append_1", [jr.JStr(": ")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_operator_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "SPACE")])
            jr.call(l_string_builder, "append_1", [jr.get_static("GDInstructionMetadata", "_PARAM")])
            jr.call(l_string_builder, "append_1", [l_value_param_index])
            jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "commonSeps"), "UNDERSCORE")])
            jr.set_field(this, "sentence", jr.call(l_string_builder, "toString_0", []))
            Nil
        }
        }
    this
}

fn c1_m31__markassimple(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "usageComplexity", jr.as_i(jr.JInt(2)))
    this
}

fn c1_m32__markasadvanced(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "usageComplexity", jr.as_i(jr.JInt(7)))
    this
}

fn c1_m33__markascomplex(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "usageComplexity", jr.as_i(jr.JInt(9)))
    this
}

fn c1_jinit23(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_extension_namespace, l_name, l_fullname, l_description, l_sentence, l_group, l_icon, l_small_icon] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "extensionNamespace", l_extension_namespace)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "fullname", l_fullname)
        jr.set_field(this, "description", l_description)
        jr.set_field(this, "sentence", l_sentence)
        jr.set_field(this, "group", l_group)
        jr.set_field(this, "icon", l_icon)
        jr.set_field(this, "smallIcon", l_small_icon)
        jr.set_field(this, "helpPath", jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"))
        jr.set_field(this, "canHaveSubInstructions", jr.JBool(False))
        jr.set_field(this, "hidden", jr.JBool(False))
        jr.set_field(this, "isPrivate", jr.JBool(False))
        jr.set_field(this, "objectInstruction", jr.JBool(False))
        jr.set_field(this, "behaviorInstruction", jr.JBool(False))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstructionMetadata",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDInstructionMetadata",
        "Object",
        [],
        False,
        [#("parameterFactory", jr.JNull), #("commonSeps", jr.JNull), #("stringUtil", jr.JNull), #("name", jr.JNull), #("fullname", jr.JNull), #("description", jr.JNull), #("sentence", jr.JNull), #("group", jr.JNull), #("icon", jr.JNull), #("smallIcon", jr.JNull), #("extensionNamespace", jr.JNull), #("helpPath", jr.JNull), #("canHaveSubInstructions", jr.JBool(False)), #("isPrivate", jr.JBool(False)), #("objectInstruction", jr.JBool(False)), #("behaviorInstruction", jr.JBool(False)), #("codeExtraInformation", jr.JNull), #("parameterList", jr.JNull), #("hidden", jr.JBool(False)), #("usageComplexity", jr.JInt(0))],
        [#("_PARAM", jr.JStr("_PARAM")), #("_OF_PARAM0_", jr.JStr(" of _PARAM0_ "))],
        [
            jr.Method("addParameter_4", ["String", "String", "String", "boolean"], False, c1_m24__addparameter), 
            jr.Method("addCodeOnlyParameter_2", ["String", "String"], False, c1_m25__addcodeonlyparameter), 
            jr.Method("useStandardRelationalOperatorParameters_1", ["String"], False, c1_m26__usestandardrelationaloperatorparameters), 
            jr.Method("setParameterLongDescription_1", ["String"], False, c1_m27__setparameterlongdescription), 
            jr.Method("setDefaultValue_1", ["String"], False, c1_m28__setdefaultvalue), 
            jr.Method("setHidden_0", [], False, c1_m29__sethidden), 
            jr.Method("useStandardOperatorParameters_1", ["String"], False, c1_m30__usestandardoperatorparameters), 
            jr.Method("markAsSimple_0", [], False, c1_m31__markassimple), 
            jr.Method("markAsAdvanced_0", [], False, c1_m32__markasadvanced), 
            jr.Method("markAsComplex_0", [], False, c1_m33__markascomplex), 
            jr.Method("jinit_8", ["String", "String", "String", "String", "String", "String", "String", "String"], False, c1_jinit23)],
        c1_jfields,
        c1_jclinit,
    )
}

