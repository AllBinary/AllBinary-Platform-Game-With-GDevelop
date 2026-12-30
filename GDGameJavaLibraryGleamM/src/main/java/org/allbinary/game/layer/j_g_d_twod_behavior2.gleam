// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTwodBehavior2

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_behavior] = jargs
        jr.super_init("GDTwodBehavior", this, [l_animation_behavior])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTwodBehavior2",
        "org.allbinary.game.layer.GDTwodBehavior2",
        "GDTwodBehavior",
        [],
        False,
        [#("rotationRemainder_pGDTwodBehavior2", jr.JFloat(0.0))],
        [],
        [
            jr.Method("jinit_1", ["GDAnimationBehaviorBase"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

