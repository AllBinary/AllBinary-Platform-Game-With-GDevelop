// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.metadata
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDExtraInformation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "type", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "NULL_STRING"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__setmanipulatedtype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
        jr.set_field(this, "type", l_type)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDExtraInformation",
        "org.allbinary.gdevelop.extensions.builtin.metadata.GDExtraInformation",
        "Object",
        [],
        False,
        [#("type", jr.JNull)],
        [],
        [
            jr.Method("setManipulatedType_1", ["String"], False, c1_m2__setmanipulatedtype), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

