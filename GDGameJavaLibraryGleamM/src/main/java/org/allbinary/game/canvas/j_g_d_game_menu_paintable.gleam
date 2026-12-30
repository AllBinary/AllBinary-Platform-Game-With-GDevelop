// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameMenuPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_paintable] = jargs
        jr.super_init("GameScrollMenuPaintable", this, [jr.new("MainGameDemoStatePaintable", [jr.call_static("OwnershipPaintable", "getInstance_0", []), l_paintable]), jr.call_static("OwnershipPaintable", "getInstance_0", []), jr.call_static("GDGameHelpPaintable", "getInstance_0", []), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "YELLOW")])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameMenuPaintable",
        "org.allbinary.game.canvas.GDGameMenuPaintable",
        "GameScrollMenuPaintable",
        [],
        False,
        [],
        [],
        [
            jr.Method("jinit_1", ["Paintable"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

