// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDObjectStrings

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "GDOBJECT", jr.JStr("GDObject"))
    jr.set_field(this, "NAME", jr.JStr("name"))
    jr.set_field(this, "GD_GAME_LAYER_WAS_NULL", jr.JStr("GDGameLayer was null"))
    jr.set_field(this, "CALLING_GDNODE", jr.JStr(" calling GDNode: "))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDObjectStrings", "instance", jr.new("GDObjectStrings", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDObjectStrings", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDObjectStrings",
        "org.allbinary.game.layout.GDObjectStrings",
        "Object",
        [],
        False,
        [#("GDOBJECT", jr.JNull), #("NAME", jr.JNull), #("GD_GAME_LAYER_WAS_NULL", jr.JNull), #("CALLING_GDNODE", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

