// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDSprite

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "polygon2dList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "hasCustomCollisionMask", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_project_strings, "HAS_CUSTOM_COLLISION_MASK")]))
        jr.set_field(this, "imageAsString", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "IMAGE")]))
        let l_json_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_project_strings, "POINTS")])
        let l_size = jr.as_i(jr.call(l_json_array, "length_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "pointList"), "add_1", [jr.new("GDPoint", [jr.call(l_json_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
        jr.set_field(this, "originPoint", jr.new("GDPoint", [jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_project_strings, "ORIGIN_POINTS")])]))
        jr.set_field(this, "centerPoint", jr.new("GDPoint", [jr.call(l_json_object, "getJSONObject_1", [jr.get_field(l_project_strings, "CENTER_POINTS")])]))
        let l_polygon2d_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_project_strings, "CUSTOM_COLLISION_MASK")])
        let l_size2 = jr.as_i(jr.call(l_polygon2d_j_s_o_n_array, "length_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "polygon2dList"), "add_1", [jr.new("GDPolygon2d", [jr.call(l_polygon2d_j_s_o_n_array, "getJSONArray_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSprite",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDSprite",
        "Object",
        [],
        False,
        [#("hasCustomCollisionMask", jr.JBool(False)), #("imageAsString", jr.JNull), #("pointList", jr.JNull), #("originPoint", jr.JNull), #("centerPoint", jr.JNull), #("polygon2dList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

