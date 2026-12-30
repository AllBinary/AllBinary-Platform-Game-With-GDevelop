// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDResourceFolder

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "resourceList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        let l_json_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "RESOURCES")])
        let l_size = jr.as_i(jr.call(l_json_array, "length_0", []))
        let l_next_j_s_o_n_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_json_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "resourceList"), "add_1", [jr.call(jr.get(l_next_j_s_o_n_object), "getString_1", [jr.get_field(l_gd_project_strings, "NAME")])])
            Nil
        })
            Nil
        }
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_static("GDResourceFolder", "RESOURCES"), jr.call(jr.get_field(this, "resourceList"), "size_0", [])), this, jr.get_field(l_common_strings, "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDResourceFolder",
        "org.allbinary.gdevelop.json.GDResourceFolder",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("name", jr.JNull), #("resourceList", jr.JNull)],
        [#("RESOURCES", jr.JStr("Resources: "))],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

