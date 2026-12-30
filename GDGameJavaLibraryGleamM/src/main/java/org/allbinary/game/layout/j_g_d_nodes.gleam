// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "runnableList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_gd_node = jr.cell(jr.JNull)
        let l_size2 = jr.as_i(jr.call(jr.get_field(this, "runnableList"), "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_gd_node, jr.call(jr.get_field(this, "runnableList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.get_field(jr.get(l_gd_node), "currentRunnable"), "run_0", [])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m3__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_gd_node = jr.cell(jr.JNull)
        let l_size2 = jr.as_i(jr.call(jr.get_field(this, "runnableList"), "size_0", []))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size2) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_gd_node, jr.call(jr.get_field(this, "runnableList"), "get_1", [jr.get(l_index)]))
            jr.set_field(jr.get(l_gd_node), "currentRunnable", jr.call_static("NullRunnable", "getInstance_0", []))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDNodes",
        "org.allbinary.game.layout.GDNodes",
        "Object",
        [],
        False,
        [#("runnableList", jr.JNull)],
        [],
        [
            jr.Method("process_0", [], False, c1_m2__process), 
            jr.Method("clear_0", [], False, c1_m3__clear), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

