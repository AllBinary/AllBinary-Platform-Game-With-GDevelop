// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "kind", l_kind)
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "metadata", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "METADATA")]))
        jr.set_field(this, "userAdded", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "USER_ADDED")]))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "ORIGIN")])) {
            True -> {
            let l_origin_j_s_o_n_object = jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "ORIGIN")])
            jr.set_field(this, "originName", jr.call(l_origin_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
            jr.set_field(this, "originIdentifier", jr.call(l_origin_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "IDENTIFIER")]))
            Nil
        }
            False -> {
            jr.set_field(this, "originName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
            jr.set_field(this, "originIdentifier", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
            Nil
        }
        }
        jr.set_field(this, "fileAsString", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "FILE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDResource",
        "org.allbinary.gdevelop.json.resource.GDResource",
        "Object",
        [],
        False,
        [#("kind", jr.JNull), #("name", jr.JNull), #("metadata", jr.JNull), #("originName", jr.JNull), #("originIdentifier", jr.JNull), #("userAdded", jr.JBool(False)), #("fileAsString", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

