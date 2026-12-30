// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDAnimationBehaviorBaseFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDAnimationBehaviorBaseFactory", "instance", jr.new("GDAnimationBehaviorBaseFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDAnimationBehaviorBaseFactory", "instance")
}

fn c1_m3__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.call_static("GDAnimationBehaviorBase", "getInstance_0", [])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAnimationBehaviorBaseFactory",
        "org.allbinary.game.layer.GDAnimationBehaviorBaseFactory",
        "Object",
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

