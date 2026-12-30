// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1LayoutUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "scale", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1LayoutUtil", "instance", jr.new("GD1LayoutUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1LayoutUtil", "instance")
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1LayoutUtil",
        "org.allbinary.game.canvas.GD1LayoutUtil",
        "Object",
        [],
        False,
        [#("scale", jr.JFloat(0.0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}


