// Generated Code Do Not Modify
// package org.allbinary.game.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameJ2MEResourceInitialization

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m1__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call_super("GDGameResourceInitialization", this, "init_0", [])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDGameResourceInitialization", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameJ2MEResourceInitialization",
        "org.allbinary.game.resource.GDGameJ2MEResourceInitialization",
        "GDGameResourceInitialization",
        [],
        False,
        [],
        [],
        [
            jr.Method("init_0", [], False, c1_m1__init), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

