// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDEffect

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "doubleParameterMap", jr.new("ABHashMap", []))
    jr.set_field(this, "stringParameterMap", jr.new("ABHashMap", []))
    jr.set_field(this, "booleanParameterMap", jr.new("ABHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "effectType", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "EFFECT_TYPE")]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDEffect",
        "org.allbinary.gdevelop.json.GDEffect",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("effectType", jr.JNull), #("doubleParameterMap", jr.JNull), #("stringParameterMap", jr.JNull), #("booleanParameterMap", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

