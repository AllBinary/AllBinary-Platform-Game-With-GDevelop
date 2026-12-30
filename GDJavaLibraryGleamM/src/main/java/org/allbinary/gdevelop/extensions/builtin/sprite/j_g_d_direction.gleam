// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDDirection

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "spriteList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "looping", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_project_strings, "LOOPING")]))
        jr.set_field(this, "timeBetweenFrames", jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_project_strings, "TIME_BETWEEN_FRAMES")])))
        let l_json_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_project_strings, "SPRITES")])
        let l_size = jr.as_i(jr.call(l_json_array, "length_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "spriteList"), "add_1", [jr.new("GDSprite", [jr.call(l_json_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDDirection",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDDirection",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("looping", jr.JBool(False)), #("timeBetweenFrames", jr.JInt(0)), #("spriteList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

