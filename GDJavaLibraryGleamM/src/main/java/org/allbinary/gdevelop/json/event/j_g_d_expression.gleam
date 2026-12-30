// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDExpression

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "plainString")
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_plain_string] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "plainString", l_plain_string)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDExpression",
        "org.allbinary.gdevelop.json.event.GDExpression",
        "Object",
        [],
        False,
        [#("plainString", jr.JNull)],
        [],
        [
            jr.Method("toString_0", [], False, c1_m3__tostring), 
            jr.Method("jinit_1", ["String"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

