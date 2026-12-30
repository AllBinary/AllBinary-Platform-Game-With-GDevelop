// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLayout

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "objectList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "initialInstanceList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "layerList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "variableList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "behaviorContentList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "eventList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "basicColor", jr.call(jr.call_static("BasicColorFactory", "getInstance_0", []), "createInstanceARGB_5", [jr.get_field(jr.call_static("BasicColorUtil", "getInstance_0", []), "ALPHA"), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "R")]), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "G_V")]), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "B")]), jr.get_field(this, "name")]))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "TITLE")])) {
            True -> {
            jr.set_field(this, "title", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TITLE")]))
            Nil
        }
            False -> {
            jr.set_field(this, "title", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            Nil
        }
        }
        jr.set_field(this, "standardSortMethod", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "STANDARD_SORT_METHOD")]))
        jr.set_field(this, "stopSoundsOnStartup", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "STOP_SOUNDS_ON_STARTUP")]))
        jr.set_field(this, "disableInputWhenNotFocused", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "DISABLE_INPUT_WHEN_NOT_FOCUSED")]))
        let l_object_factory = jr.call_static("GDObjectFactory", "getInstance_0", [])
        let l_object_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "OBJECTS")])
        let l_size = jr.cell(jr.as_i(jr.call(l_object_j_s_o_n_array, "length_0", [])))
        let l_next_j_s_o_n_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_object_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "objectList"), "add_1", [jr.call(l_object_factory, "create_1", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        let l_initial_instances_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "INSTANCES")])
        jr.set(l_size, jr.as_i(jr.call(l_initial_instances_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_initial_instances_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "initialInstanceList"), "add_1", [jr.new("GDInitialInstance", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        let l_variable_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "VARIABLES")])
        jr.set(l_size, jr.as_i(jr.call(l_variable_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "variableList"), "add_1", [jr.new("GDVariable", [jr.call(l_variable_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
        let l_layers_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "LAYERS")])
        jr.set(l_size, jr.as_i(jr.call(l_layers_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_layers_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "layerList"), "add_1", [jr.new("GDLayer", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        let l_behaviors_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "BEHAVIORS_SHARED_DATA")])
        jr.set(l_size, jr.as_i(jr.call(l_behaviors_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_behaviors_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "behaviorContentList"), "add_1", [jr.new("GDBehavior", [jr.get(l_next_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        let l_event_factory = jr.call_static("GDEventFactory", "getInstance_0", [])
        let l_event_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EVENTS")])
        jr.set(l_size, jr.as_i(jr.call(l_event_j_s_o_n_array, "length_0", [])))
        let l_event = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_event, jr.call(l_event_factory, "create_1", [jr.call(l_event_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])]))
            case jr.truth(jr.ne(jr.get(l_event), jr.get_static("GDEvent", "NULL_GDEVENT"))) {
                True -> {
                jr.call(jr.get_field(this, "eventList"), "add_1", [jr.get(l_event)])
                Nil
            }
                False -> {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(l_common_strings, "EXCEPTION"), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), jr.new("Exception", [])])
                Nil
            }
            }
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLayout",
        "org.allbinary.gdevelop.json.GDLayout",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("name", jr.JNull), #("basicColor", jr.JNull), #("title", jr.JNull), #("standardSortMethod", jr.JBool(False)), #("stopSoundsOnStartup", jr.JBool(False)), #("disableInputWhenNotFocused", jr.JBool(False)), #("objectList", jr.JNull), #("initialInstanceList", jr.JNull), #("layerList", jr.JNull), #("variableList", jr.JNull), #("behaviorContentList", jr.JNull), #("eventList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

