// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDParameterMetadata

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "longDescription", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "defaultValue", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "name", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__setlongdescription(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_long_description] = jargs
        jr.set_field(this, "longDescription", l_long_description)
    this
}

fn c1_m11__setdefaultvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_default_value] = jargs
        jr.set_field(this, "defaultValue", l_default_value)
    this
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_supplementary_information, l_optional, l_description, l_code_only] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "type", l_type)
        jr.set_field(this, "supplementaryInformation", l_supplementary_information)
        jr.set_field(this, "optional", l_optional)
        jr.set_field(this, "description", l_description)
        jr.set_field(this, "codeOnly", l_code_only)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDParameterMetadata",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDParameterMetadata",
        "Object",
        [],
        False,
        [#("type", jr.JNull), #("supplementaryInformation", jr.JNull), #("optional", jr.JBool(False)), #("description", jr.JNull), #("codeOnly", jr.JBool(False)), #("longDescription", jr.JNull), #("defaultValue", jr.JNull), #("name", jr.JNull)],
        [],
        [
            jr.Method("setLongDescription_1", ["String"], False, c1_m10__setlongdescription), 
            jr.Method("setDefaultValue_1", ["String"], False, c1_m11__setdefaultvalue), 
            jr.Method("jinit_5", ["String", "String", "boolean", "String", "boolean"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

