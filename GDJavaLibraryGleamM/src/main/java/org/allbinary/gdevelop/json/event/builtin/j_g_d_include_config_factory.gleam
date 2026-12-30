// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json.event.builtin
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDIncludeConfigFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "INCLUDE_ALL", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "INCLUDE_EVENTS_GROUP", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDIncludeConfigFactory", "instance", jr.new("GDIncludeConfigFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDIncludeConfigFactory", "instance")
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDIncludeConfigFactory",
        "org.allbinary.gdevelop.json.event.builtin.GDIncludeConfigFactory",
        "Object",
        [],
        False,
        [#("INCLUDE_ALL", jr.JInt(0)), #("INCLUDE_EVENTS_GROUP", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

