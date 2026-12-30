// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDJsonResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_json_object] = jargs
        jr.super_init("GDResource", this, [l_kind, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "disablePreload", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "DISABLE_PRELOAD")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDJsonResource",
        "org.allbinary.gdevelop.json.resource.GDJsonResource",
        "GDResource",
        [],
        False,
        [#("disablePreload", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

