// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNodeUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "NULL_GDNODE", jr.new("GDNode", [jr.get_static("Integer", "MIN_VALUE")]))
    jr.set_field(this, "gdNodesList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDNodeUtil", "instance", jr.new("GDNodeUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDNodeUtil", "instance")
}

fn c1_m5__getorcreateinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
        jr.while_simple(fn() { jr.gt(l_index, jr.sub(jr.call(jr.get_field(this, "gdNodesList"), "size_0", []), jr.JInt(1))) }, fn() {
            jr.call(jr.get_field(this, "gdNodesList"), "add_1", [jr.new("GDNodes", [])])
            Nil
        })
    jr.call(jr.get_field(this, "gdNodesList"), "get_1", [l_index])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNodeUtil",
        "org.allbinary.game.layout.GDNodeUtil",
        "Object",
        [],
        False,
        [#("NULL_GDNODE", jr.JNull), #("gdNodesList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getOrCreateInstance_1", ["int"], False, c1_m5__getorcreateinstance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

