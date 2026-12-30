// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "CANVAS_NEW", jr.JStr("Canvas is to new to process this action: "))
    jr.set_field(this, "SCENE_NEW", jr.JStr("Scene is to new to process this action: "))
    jr.set_field(this, "LONG_RUNNING_WHILE_LOOP", jr.JStr(" Long Running While Loop: "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDStrings", "instance", jr.new("GDStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDStrings",
        "org.allbinary.game.layout.GDStrings",
        "Object",
        [],
        False,
        [#("CANVAS_NEW", jr.JNull), #("SCENE_NEW", jr.JNull), #("LONG_RUNNING_WHILE_LOOP", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

