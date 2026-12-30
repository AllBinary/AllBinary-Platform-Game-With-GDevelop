// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDEvent", "NULL_GDEVENT", jr.new("GDEvent", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"), jr.get_static("JSONObject", "NULL_JSONOBJECT")]))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "type", l_type)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDEvent",
        "org.allbinary.gdevelop.json.event.GDEvent",
        "Object",
        [],
        False,
        [#("type", jr.JNull)],
        [#("NULL_GDEVENT", jr.JNull)],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

