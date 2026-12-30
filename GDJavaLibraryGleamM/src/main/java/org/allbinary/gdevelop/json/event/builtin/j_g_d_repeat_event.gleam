// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRepeatEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "repeatNumberExpressionSelected", jr.JBool(False))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDStandardEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "repeatNumberExpression", jr.new("GDExpression", [jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "REPEAT_EXPRESSION")])]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRepeatEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDRepeatEvent",
        "GDStandardEvent",
        [],
        False,
        [#("repeatNumberExpression", jr.JNull), #("repeatNumberExpressionSelected", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

