// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDSoftJoystickAnimationBehaviorBaseFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSoftJoystickAnimationBehaviorBaseFactory", "instance", jr.new("GDSoftJoystickAnimationBehaviorBaseFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDSoftJoystickAnimationBehaviorBaseFactory", "instance")
}

fn c1_m3__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.new("GDSoftJoystickAnimationBehavior", [])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBaseFactory", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSoftJoystickAnimationBehaviorBaseFactory",
        "org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory",
        "GDAnimationBehaviorBaseFactory",
        [],
        False,
        [],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("create_0", [], False, c1_m3__create), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

