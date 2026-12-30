// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPolygon2d

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_array] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_size = jr.as_i(jr.call(l_json_array, "length_0", []))
        let l_json_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_json_object, jr.call(l_json_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "pointList"), "add_1", [jr.call(l_point_factory, "createXY_2", [jr.call(jr.get(l_json_object), "getInt_1", [jr.get_field(l_project_strings, "X")]), jr.call(jr.get(l_json_object), "getInt_1", [jr.get_field(l_project_strings, "Y")])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPolygon2d",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDPolygon2d",
        "Object",
        [],
        False,
        [#("pointList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONArray"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

