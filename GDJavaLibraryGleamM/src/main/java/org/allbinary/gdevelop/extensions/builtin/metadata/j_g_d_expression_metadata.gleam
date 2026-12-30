// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDExpressionMetadata

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "parameterFactory", jr.call_static("GDParameterFactory", "getInstance_0", []))
    jr.set_field(this, "parameterMetadataList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "helpPath", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m14__addparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_description, l_optional_object_type, l_parameter_is_optional] = jargs
        let l_supplementary_information = case jr.truth(case jr.truth(jr.call(jr.get_field(this, "parameterFactory"), "isObject_1", [l_type])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "parameterFactory"), "isBehavior_1", [l_type]) }) { True -> case jr.truth(jr.call(l_optional_object_type, "isEmpty_0", [])) { True -> jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING") False -> jr.concat(jr.get_field(this, "extensionNamespace"), l_optional_object_type) } False -> l_optional_object_type }
        let l_parameter_metadata = jr.new("GDParameterMetadata", [l_type, l_supplementary_information, l_parameter_is_optional, l_description, jr.JBool(False)])
        jr.call(jr.get_field(this, "parameterMetadataList"), "add_1", [l_parameter_metadata])
    this
}

fn c1_m15__addcodeonlyparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_supplementary_information] = jargs
        let l_parameter_metadata = jr.new("GDParameterMetadata", [l_type, l_supplementary_information, jr.JBool(False), jr.get_field(jr.get_field(this, "stringUtil"), "EMPTY_STRING"), jr.JBool(True)])
        jr.call(jr.get_field(this, "parameterMetadataList"), "add_1", [l_parameter_metadata])
    this
}

fn c1_m16__sethidden(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "shown", jr.JBool(False))
    this
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_return_type, l_extension_namespace, l_name, l_fullname, l_description, l_group, l_smallicon] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "returnType", l_return_type)
        jr.set_field(this, "extensionNamespace", l_extension_namespace)
        jr.set_field(this, "fullname", l_fullname)
        jr.set_field(this, "description", l_description)
        jr.set_field(this, "group", l_group)
        jr.set_field(this, "shown", jr.JBool(True))
        jr.set_field(this, "smallIconFilename", l_smallicon)
        jr.set_field(this, "isPrivate", jr.JBool(False))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDExpressionMetadata",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDExpressionMetadata",
        "Object",
        [],
        False,
        [#("stringUtil", jr.JNull), #("parameterFactory", jr.JNull), #("returnType", jr.JNull), #("fullname", jr.JNull), #("description", jr.JNull), #("group", jr.JNull), #("smallIconFilename", jr.JNull), #("extensionNamespace", jr.JNull), #("isPrivate", jr.JBool(False)), #("parameterMetadataList", jr.JNull), #("shown", jr.JBool(False)), #("helpPath", jr.JNull)],
        [],
        [
            jr.Method("addParameter_4", ["String", "String", "String", "boolean"], False, c1_m14__addparameter), 
            jr.Method("addCodeOnlyParameter_2", ["String", "String"], False, c1_m15__addcodeonlyparameter), 
            jr.Method("setHidden_0", [], False, c1_m16__sethidden), 
            jr.Method("jinit_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_jinit13)],
        c1_jfields,
        c1_jclinit,
    )
}

