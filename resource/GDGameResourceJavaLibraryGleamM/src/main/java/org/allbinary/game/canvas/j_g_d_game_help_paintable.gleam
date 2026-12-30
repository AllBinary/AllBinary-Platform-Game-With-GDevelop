// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameHelpPaintable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameHelpPaintable", "SINGLETON", jr.new("GDGameHelpPaintable", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGameHelpPaintable", "SINGLETON")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("HelpPaintable", this, [jr.JStr("Help Screen"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLACK"), jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED")])
        c1_jfields(this)
        jr.call_inherited(this, "GDGameHelpPaintable", "setInputInfoP_1", [jr.array_of("L", [jr.JStr("Line 1"), jr.JStr("Line 2")])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameHelpPaintable",
        "org.allbinary.game.canvas.GDGameHelpPaintable",
        "HelpPaintable",
        [],
        False,
        [],
        [#("SINGLETON", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

