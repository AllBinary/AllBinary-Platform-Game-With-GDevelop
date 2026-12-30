// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameStaticInitializer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__initgame(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource_initialization_array, l_portion] = jargs
    let l_portion = jr.as_i(l_portion)
        jr.super_init("CommonGameInitialization", this, [l_resource_initialization_array, l_portion])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameStaticInitializer",
        "org.allbinary.game.init.GDGameStaticInitializer",
        "CommonGameInitialization",
        [],
        False,
        [],
        [],
        [
            jr.Method("initGame_0", [], False, c1_m2__initgame), 
            jr.Method("jinit_2", ["ResourceInitializationArr", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

