// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLowrandomSound

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDLowrandomSound", "soundInterface", jr.new("GDLowrandomSound", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDLowrandomSound", "soundInterface")
}

fn c1_m4__getduration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.JInt(0))
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("CompositeSound", this, [jr.JStr("resource:/wav/lowrandom.wav")])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLowrandomSound",
        "org.allbinary.game.gd.resource.GDLowrandomSound",
        "CompositeSound",
        [],
        False,
        [],
        [#("soundInterface", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("getDuration_0", [], False, c1_m4__getduration), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}


