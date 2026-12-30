// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class DraggableBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("DraggableBehavior", "instance", jr.new("DraggableBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("DraggableBehavior", "instance")
}

fn c1_m4__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_index, l_graphics] = jargs
    let l_index = jr.as_i(l_index)
    jr.JBool(False)
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "DraggableBehavior",
        "org.allbinary.game.layer.behavior.DraggableBehavior",
        "GDBehavior",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("process_3", ["BasicArrayList", "int", "Graphics"], False, c1_m4__process), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

