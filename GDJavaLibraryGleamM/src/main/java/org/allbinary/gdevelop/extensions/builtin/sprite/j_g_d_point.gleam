// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPoint

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "NAME")]))
        let l_automatic = jr.cell(jr.JBool(False))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_project_strings, "AUTOMATIC")])) {
            True -> {
            jr.set(l_automatic, jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_project_strings, "AUTOMATIC")]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "automatic", jr.get(l_automatic))
        jr.set_field(this, "x", jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_project_strings, "X")])))
        jr.set_field(this, "y", jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_project_strings, "Y")])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPoint",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDPoint",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("name", jr.JNull), #("automatic", jr.JBool(False)), #("x", jr.JInt(0)), #("y", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

