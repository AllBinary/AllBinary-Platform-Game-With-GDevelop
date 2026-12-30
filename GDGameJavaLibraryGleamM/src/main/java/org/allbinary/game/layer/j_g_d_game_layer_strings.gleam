// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameLayerStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "ADD_FORCE_AL", jr.JStr("AddForceUsingPolarCoordinates"))
    jr.set_field(this, "LENGTH", jr.JStr("length: "))
    jr.set_field(this, "MULTIPLE_TIMES", jr.JStr("Attempting to add to cache more than 1 time: "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameLayerStrings", "instance", jr.new("GDGameLayerStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameLayerStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameLayerStrings",
        "org.allbinary.game.layer.GDGameLayerStrings",
        "Object",
        [],
        False,
        [#("ADD_FORCE_AL", jr.JNull), #("LENGTH", jr.JNull), #("MULTIPLE_TIMES", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

