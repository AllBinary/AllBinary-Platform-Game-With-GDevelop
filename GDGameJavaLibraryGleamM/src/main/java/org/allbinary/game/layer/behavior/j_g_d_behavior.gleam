// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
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

fn c1_m1__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics] = jargs
    let l_index = jr.as_i(l_index)
    jr.JBool(False)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDBehavior",
        "org.allbinary.game.layer.behavior.GDBehavior",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("process_3", ["BasicArrayList", "int", "Graphics"], False, c1_m1__process), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

