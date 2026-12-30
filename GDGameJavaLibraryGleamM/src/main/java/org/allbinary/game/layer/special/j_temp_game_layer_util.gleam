// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class TempGameLayerUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "gameLayerArray", jr.new_array("L", 1, [jr.JInt(5)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("TempGameLayerUtil", "instance", jr.new("TempGameLayerUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("TempGameLayerUtil", "instance")
}

fn c1_m4__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(5)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "gameLayerArray"), jr.get(l_index), jr.JNull)
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m5__clear2(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "clear_0", [])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "TempGameLayerUtil",
        "org.allbinary.game.layer.special.TempGameLayerUtil",
        "Object",
        [],
        False,
        [#("gameLayerArray", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("clear_0", [], False, c1_m4__clear), 
            jr.Method("clear2_0", [], False, c1_m5__clear2), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

