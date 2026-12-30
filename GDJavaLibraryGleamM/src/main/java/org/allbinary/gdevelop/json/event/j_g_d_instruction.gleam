// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDInstruction

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "parametersExpressionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_type_j_s_o_n_object = jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "TYPE")])
        jr.set_field(this, "typeValue", jr.call(l_type_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "VALUE")]))
        let l_expression_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "PARAMETERS")])
        let l_size = jr.as_i(jr.call(l_expression_j_s_o_n_array, "length_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "parametersExpressionList"), "add_1", [jr.new("GDExpression", [jr.call(l_expression_j_s_o_n_array, "getString_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstruction",
        "org.allbinary.gdevelop.json.event.GDInstruction",
        "Object",
        [],
        False,
        [#("typeValue", jr.JNull), #("parametersExpressionList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

