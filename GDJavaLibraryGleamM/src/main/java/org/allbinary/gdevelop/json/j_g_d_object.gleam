// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDObject

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "variableList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "effectsList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "behaviorContentList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "jsonObject", l_json_object)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "type", l_type)
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "TAGS")])) {
            True -> {
            jr.set_field(this, "tags", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TAGS")]))
            Nil
        }
            False -> {
            jr.set_field(this, "tags", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            Nil
        }
        }
        let l_variable_j_s_o_n_array = case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "VARIABLES")])) { True -> jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "VARIABLES")]) False -> jr.new("JSONArray", []) }
        let l_size = jr.cell(jr.as_i(jr.call(l_variable_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "variableList"), "add_1", [jr.new("GDVariable", [jr.call(l_variable_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "EFFECTS")])) {
            True -> {
            let l_effects_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EFFECTS")])
            jr.set(l_size, jr.as_i(jr.call(l_effects_j_s_o_n_array, "length_0", [])))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.call(jr.get_field(this, "effectsList"), "add_1", [jr.new("GDEffect", [jr.call(l_effects_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        let l_behaviors_j_s_o_n_array = case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "BEHAVIORS")])) { True -> jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "BEHAVIORS")]) False -> jr.new("JSONArray", []) }
        jr.set(l_size, jr.as_i(jr.call(l_behaviors_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "behaviorContentList"), "add_1", [jr.new("GDBehavior", [jr.call(l_behaviors_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDObject",
        "org.allbinary.gdevelop.json.GDObject",
        "Object",
        [],
        False,
        [#("jsonObject", jr.JNull), #("type", jr.JNull), #("name", jr.JNull), #("tags", jr.JNull), #("variableList", jr.JNull), #("effectsList", jr.JNull), #("behaviorContentList", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

