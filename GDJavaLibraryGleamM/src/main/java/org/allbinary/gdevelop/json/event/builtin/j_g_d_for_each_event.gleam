// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDForEachEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDStandardEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        jr.set_field(this, "objectsToPickExpression", jr.new("GDExpression", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")]))
        jr.set_field(this, "objectsToPickSelected", jr.JBool(False))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDForEachEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDForEachEvent",
        "GDStandardEvent",
        [],
        False,
        [#("objectsToPickExpression", jr.JNull), #("objectsToPickSelected", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

