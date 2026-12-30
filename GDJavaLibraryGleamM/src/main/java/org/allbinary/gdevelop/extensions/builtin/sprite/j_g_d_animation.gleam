// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "directionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "NAME")]))
        jr.set_field(this, "useMultipleDirections", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_project_strings, "USE_MULTIPLE_DIRECTIONS")]))
        let l_json_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_project_strings, "DIRECTIONS")])
        let l_size = jr.as_i(jr.call(l_json_array, "length_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "directionList"), "add_1", [jr.new("GDDirection", [jr.call(l_json_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAnimation",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDAnimation",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("useMultipleDirections", jr.JBool(False)), #("directionList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

