// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDWhileEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "whileConditionInstructionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDStandardEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "justCreatedByTheUser", jr.JBool(False))
        jr.set_field(this, "infiniteLoopWarning", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "INFINITE_LOOP_WARNING")]))
        let l_while_condition_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "WHILE_CONDITIONS")])
        let l_size = jr.as_i(jr.call(l_while_condition_j_s_o_n_array, "length_0", []))
        let l_next_j_s_o_n_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_while_condition_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "whileConditionInstructionList"), "add_1", [jr.new("GDInstruction", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDWhileEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDWhileEvent",
        "GDStandardEvent",
        [],
        False,
        [#("whileConditionInstructionList", jr.JNull), #("infiniteLoopWarning", jr.JBool(False)), #("justCreatedByTheUser", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

