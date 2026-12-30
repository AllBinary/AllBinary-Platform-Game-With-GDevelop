// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TempMovementBehaviorFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "movementBehavior", jr.get_static("TempMovementBehavior", "NULL_TEMP_MOVEMENT_BEHAVIOR"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TempMovementBehaviorFactory", "instance", jr.new("TempMovementBehaviorFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TempMovementBehaviorFactory", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TempMovementBehaviorFactory",
        "org.allbinary.game.layer.special.TempMovementBehaviorFactory",
        "Object",
        [],
        False,
        [#("movementBehavior", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

