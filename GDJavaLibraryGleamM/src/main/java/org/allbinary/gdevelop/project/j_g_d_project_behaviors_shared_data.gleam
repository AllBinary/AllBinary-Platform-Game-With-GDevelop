// Generated Code Do Not Modify
// package org.allbinary.gdevelop.project
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDProjectBehaviorsSharedData

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDProjectBehaviorsSharedData", "NULL_GDBEHAVIORSHAREDDATA", jr.new("GDProjectBehaviorsSharedData", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING")]))
    jr.JNull
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "type", l_type)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDProjectBehaviorsSharedData",
        "org.allbinary.gdevelop.project.GDProjectBehaviorsSharedData",
        "Object",
        [],
        False,
        [#("type", jr.JNull)],
        [#("NULL_GDBEHAVIORSHAREDDATA", jr.JNull)],
        [
            jr.Method("jinit_1", ["String"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}

