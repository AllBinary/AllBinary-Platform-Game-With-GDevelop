// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDAudioResource

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_json_object] = jargs
        jr.super_init("GDResource", this, [l_kind, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "preloadAsSound", case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "PRELOAD_AS_SOUND")])) { True -> jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "PRELOAD_AS_SOUND")]) False -> jr.JBool(False) })
        jr.set_field(this, "preloadAsMusic", case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "PRELOAD_AS_MUSIC")])) { True -> jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "PRELOAD_AS_MUSIC")]) False -> jr.JBool(False) })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAudioResource",
        "org.allbinary.gdevelop.json.resource.GDAudioResource",
        "GDResource",
        [],
        False,
        [#("preloadAsSound", jr.JBool(False)), #("preloadAsMusic", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

