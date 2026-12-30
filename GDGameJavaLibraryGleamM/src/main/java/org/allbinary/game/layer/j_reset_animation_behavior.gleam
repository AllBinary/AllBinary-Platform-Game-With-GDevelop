// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ResetAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ResetAnimationBehavior", "instance", jr.new("ResetAnimationBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ResetAnimationBehavior", "instance")
}

fn c1_m3__resetanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_indexed_animation_interface_array, l_animation_index] = jargs
    let l_animation_index = jr.as_i(l_animation_index)
        jr.call(jr.aget(l_indexed_animation_interface_array, l_animation_index), "setFrame_1", [jr.JInt(0)])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ResetAnimationBehavior",
        "org.allbinary.game.layer.ResetAnimationBehavior",
        "Object",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("resetAnimation_2", ["IndexedAnimationArr", "int"], False, c1_m3__resetanimation), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

