// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class BaseGDNodeStats

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m2__push(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_name] = jargs
    let l_index = jr.as_i(l_index)
    let l_name = jr.as_i(l_name)
    jr.JNull
}

fn c1_m3__log(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_string_builder, l_any_type] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "BaseGDNodeStats",
        "org.allbinary.game.layout.BaseGDNodeStats",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("reset_0", [], False, c1_m1__reset), 
            jr.Method("push_2", ["int", "int"], False, c1_m2__push), 
            jr.Method("log_2", ["StringMaker", "Object"], False, c1_m3__log), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

