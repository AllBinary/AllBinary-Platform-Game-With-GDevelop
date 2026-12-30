// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDCamera

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "defaultSize", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "DEFAULT_SIZE")]))
        jr.set_field(this, "defaultViewport", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "DEFAULT_VIEWPORT")]))
        jr.set_field(this, "width", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "WIDTH")])))
        jr.set_field(this, "height", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "HEIGHT")])))
        jr.set_field(this, "x1", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "VIEWPORT_LEFT")])))
        jr.set_field(this, "y1", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "VIEWPORT_TOP")])))
        jr.set_field(this, "x2", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "VIEWPORT_RIGHT")])))
        jr.set_field(this, "y2", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "VIEWPORT_BOTTOM")])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCamera",
        "org.allbinary.gdevelop.json.GDCamera",
        "Object",
        [],
        False,
        [#("defaultSize", jr.JBool(False)), #("defaultViewport", jr.JBool(False)), #("x1", jr.JDouble(0.0)), #("y1", jr.JDouble(0.0)), #("x2", jr.JDouble(0.0)), #("y2", jr.JDouble(0.0)), #("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

