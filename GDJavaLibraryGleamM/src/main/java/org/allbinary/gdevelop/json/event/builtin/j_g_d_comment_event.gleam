// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDCommentEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_color_j_s_o_n_object = jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "COLOR")])
        jr.set_field(this, "r", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "R")])))
        jr.set_field(this, "g", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "G")])))
        jr.set_field(this, "b", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "B")])))
        jr.set_field(this, "textR", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "TEXT_R")])))
        jr.set_field(this, "textG", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "TEXT_G")])))
        jr.set_field(this, "textB", jr.as_i(jr.call(l_color_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "TEXT_B")])))
        jr.set_field(this, "comment1", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "COMMENT")]))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "COMMENT2")])) {
            True -> {
            jr.set_field(this, "comment2", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "COMMENT2")]))
            Nil
        }
            False -> {
            jr.set_field(this, "comment2", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
            Nil
        }
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCommentEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDCommentEvent",
        "GDEvent",
        [],
        False,
        [#("r", jr.JInt(0)), #("g", jr.JInt(0)), #("b", jr.JInt(0)), #("textR", jr.JInt(0)), #("textG", jr.JInt(0)), #("textB", jr.JInt(0)), #("comment1", jr.JNull), #("comment2", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

