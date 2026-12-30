// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDResourcesManager

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "RESOURCES", jr.JStr("GDResources: "))
    jr.set_field(this, "resourceList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDResourcesManager", "NULL_GDRESOURCEMANAGER", jr.new("GDResourcesManager", [jr.get_static("JSONObject", "NULL_JSONOBJECT")]))
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        case jr.truth(jr.eq(l_json_object, jr.get_static("JSONObject", "NULL_JSONOBJECT"))) {
            True -> {
            Nil
        }
            False -> {
            let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
            let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
            let l_resource_factory = jr.call_static("GDResourceFactory", "getInstance_0", [])
            let l_condition_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "RESOURCES")])
            let l_size = jr.as_i(jr.call(l_condition_j_s_o_n_array, "length_0", []))
            let l_next_j_s_o_n_object = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_next_j_s_o_n_object, jr.call(l_condition_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
                jr.call(jr.get_field(this, "resourceList"), "add_1", [jr.call(l_resource_factory, "create_1", [jr.get(l_next_j_s_o_n_object)])])
                Nil
            })
                Nil
            }
            jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "RESOURCES"), jr.call(jr.get_field(this, "resourceList"), "size_0", [])), this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
            Nil
        }
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDResourcesManager",
        "org.allbinary.gdevelop.json.GDResourcesManager",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("RESOURCES", jr.JNull), #("resourceList", jr.JNull)],
        [#("NULL_GDRESOURCEMANAGER", jr.JNull)],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

