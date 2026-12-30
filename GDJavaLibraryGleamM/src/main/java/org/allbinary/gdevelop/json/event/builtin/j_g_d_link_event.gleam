// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLinkEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_include_config_factory = jr.call_static("GDIncludeConfigFactory", "getInstance_0", [])
        let l_include_j_s_o_n_object = jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "INCLUDE")])
        jr.set_field(this, "includeConfig", jr.as_i(jr.call(l_include_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "INCLUDE_CONFIG")])))
        jr.set_field(this, "target", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TARGET")]))
        case jr.truth(jr.eq(jr.get_field(this, "includeConfig"), jr.get_field(l_include_config_factory, "INCLUDE_ALL"))) {
            True -> {
            jr.set_field(this, "eventsGroupName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(this, "includeConfig"), jr.get_field(l_include_config_factory, "INCLUDE_EVENTS_GROUP"))) {
            True -> {
            jr.set_field(this, "eventsGroupName", jr.call(l_include_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "EVENTS_GROUP")]))
            Nil
        }
            False -> {
            jr.set_field(this, "eventsGroupName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), jr.new("Exception", [])])
            Nil
        }
        }
        }
        jr.set_field(this, "includeStart", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "includeEnd", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "linkWasInvalid", jr.JBool(False))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLinkEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDLinkEvent",
        "GDEvent",
        [],
        False,
        [#("logUtil", jr.JNull), #("target", jr.JNull), #("includeConfig", jr.JInt(0)), #("eventsGroupName", jr.JNull), #("includeStart", jr.JInt(0)), #("includeEnd", jr.JInt(0)), #("linkWasInvalid", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

