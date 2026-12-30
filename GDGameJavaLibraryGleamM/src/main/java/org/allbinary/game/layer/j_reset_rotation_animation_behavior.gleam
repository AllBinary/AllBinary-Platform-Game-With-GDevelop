// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ResetRotationAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "frameUtil", jr.call_static("FrameUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("ResetRotationAnimationBehavior", "instance", jr.new("ResetRotationAnimationBehavior", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("ResetRotationAnimationBehavior", "instance")
}

fn c1_m4__resetanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_indexed_animation_interface_array, l_animation_index] = jargs
    let l_animation_index = jr.as_i(l_animation_index)
        jr.call(jr.aget(l_indexed_animation_interface_array, l_animation_index), "setFrame_1", [jr.call(jr.get_field(this, "frameUtil"), "getFrameForAngle_2", [jr.to_s(jr.JInt(0)), jr.JInt(1)])])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("ResetAnimationBehavior", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ResetRotationAnimationBehavior",
        "org.allbinary.game.layer.ResetRotationAnimationBehavior",
        "ResetAnimationBehavior",
        [],
        False,
        [#("frameUtil", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("resetAnimation_2", ["IndexedAnimationArr", "int"], False, c1_m4__resetanimation), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

