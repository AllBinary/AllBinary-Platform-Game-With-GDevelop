// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDForEachChildVariableEvent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_json_object] = jargs
        jr.super_init("GDStandardEvent", this, [l_type, l_json_object])
        c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "valueIteratorVariableName", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "VALUE_ITERATOR_VARIABLE_NAME")]))
        jr.set_field(this, "keyIteratorVariableName", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "KEY_ITERATOR_VARIABLE_NAME")]))
        jr.set_field(this, "iterableVariableName", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "ITERABLE_VARIABLE_NAME")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDForEachChildVariableEvent",
        "org.allbinary.gdevelop.json.event.builtin.GDForEachChildVariableEvent",
        "GDStandardEvent",
        [],
        False,
        [#("valueIteratorVariableName", jr.JNull), #("keyIteratorVariableName", jr.JNull), #("iterableVariableName", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["String", "JSONObject"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

