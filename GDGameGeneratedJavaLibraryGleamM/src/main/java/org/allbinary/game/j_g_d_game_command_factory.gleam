// Generated Code Do Not Modify
// package org.allbinary.game
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameCommandFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "PHASE1_GD_LAYOUT", jr.new("Command", [jr.JStr("Phase1"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("Command", "SCREEN"), jr.JInt(1)]))
    jr.set_field(this, "TITLE_GD_LAYOUT", jr.new("Command", [jr.JStr("Title"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), jr.get_static("Command", "SCREEN"), jr.JInt(1)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameCommandFactory", "instance", jr.new("GDGameCommandFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameCommandFactory", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameCommandFactory",
        "org.allbinary.game.GDGameCommandFactory",
        "Object",
        [],
        False,
        [#("PHASE1_GD_LAYOUT", jr.JNull), #("TITLE_GD_LAYOUT", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}


