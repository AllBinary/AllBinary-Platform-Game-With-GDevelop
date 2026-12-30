// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDStandardEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "conditionList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "actionList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "eventList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_event_factory = jr.call_static("GDEventFactory", "getInstance_0", [])
        let l_condition_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "CONDITIIONS")])
        let l_size = jr.cell(jr.as_i(jr.call(l_condition_j_s_o_n_array, "length_0", [])))
        let l_next_j_s_o_n_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_condition_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "conditionList"), "add_1", [jr.new("GDInstruction", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        let l_action_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "ACTIONS")])
        jr.set(l_size, jr.as_i(jr.call(l_action_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_action_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "actionList"), "add_1", [jr.new("GDInstruction", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "EVENTS")])) {
            True -> {
            let l_event_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EVENTS")])
            jr.set(l_size, jr.as_i(jr.call(l_event_j_s_o_n_array, "length_0", [])))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_next_j_s_o_n_object, jr.call(l_event_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
                jr.call(jr.get_field(this, "eventList"), "add_1", [jr.call(l_event_factory, "create_1", [jr.get(l_next_j_s_o_n_object)])])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDStandardEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDStandardEvent",
        "GDEvent",
        [],
        False,
        [#("conditionList", jr.JNull), #("actionList", jr.JNull), #("eventList", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

