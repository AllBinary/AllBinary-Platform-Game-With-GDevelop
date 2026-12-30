// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "type", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TYPE")]))
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "jsonObject", l_json_object)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDBehavior",
        "org.allbinary.gdevelop.json.GDBehavior",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("type", jr.JNull), #("jsonObject", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

