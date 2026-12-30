// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNodeStatsFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "callCountGDNodeStats", jr.new("CallCountGDNodeStats", []))
    jr.set_field(this, "callStackGDNodeStats", jr.new("CallStackGDNodeStats", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDNodeStatsFactory", "instance", jr.new("BaseGDNodeStats", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDNodeStatsFactory", "instance")
}

fn c1_m5__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "callCountGDNodeStats"), "reset_0", [])
        jr.call(jr.get_field(this, "callStackGDNodeStats"), "reset_0", [])
    jr.JNull
}

fn c1_m6__push(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_name] = jargs
    let l_index = jr.as_i(l_index)
    let l_name = jr.as_i(l_name)
        jr.call(jr.get_field(this, "callCountGDNodeStats"), "push_2", [l_index, l_name])
        jr.call(jr.get_field(this, "callStackGDNodeStats"), "push_2", [l_index, l_name])
    jr.JNull
}

fn c1_m7__log(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string_builder, l_any_type] = jargs
        jr.call(jr.get_field(this, "callCountGDNodeStats"), "log_1", [l_string_builder])
        jr.call(jr.get_field(this, "callStackGDNodeStats"), "log_2", [l_string_builder, l_any_type])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("BaseGDNodeStats", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNodeStatsFactory",
        "org.allbinary.game.layout.GDNodeStatsFactory",
        "BaseGDNodeStats",
        [],
        False,
        [#("callCountGDNodeStats", jr.JNull), #("callStackGDNodeStats", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("reset_0", [], False, c1_m5__reset), 
            jr.Method("push_2", ["int", "int"], False, c1_m6__push), 
            jr.Method("log_2", ["StringMaker", "Object"], False, c1_m7__log), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

