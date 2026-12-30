// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPhysicsContacts

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "previous", jr.new("IdentityHashMap", []))
    jr.set_field(this, "current", jr.new("IdentityHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_body] = jargs
        jr.call(jr.get_field(this, "previous"), "clear_0", [])
        {
            let l_edge = jr.cell(jr.call(l_body, "getContactList_0", []))
            jr.for_simple(fn() { jr.ne(jr.get(l_edge), jr.JNull) }, fn() { jr.set(l_edge, jr.get_field(jr.get(l_edge), "next")) Nil }, fn() {
            case jr.truth(jr.call(jr.get_field(jr.get(l_edge), "contact"), "isTouching_0", [])) {
                True -> {
                jr.call(jr.get_field(this, "previous"), "put_2", [jr.get_field(jr.get(l_edge), "other"), jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "current"), "clear_0", [])
    jr.JNull
}

fn c1_m4__sample(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_body] = jargs
        {
            let l_edge = jr.cell(jr.call(l_body, "getContactList_0", []))
            jr.for_simple(fn() { jr.ne(jr.get(l_edge), jr.JNull) }, fn() { jr.set(l_edge, jr.get_field(jr.get(l_edge), "next")) Nil }, fn() {
            case jr.truth(jr.call(jr.get_field(jr.get(l_edge), "contact"), "isTouching_0", [])) {
                True -> {
                jr.call(jr.get_field(this, "current"), "put_2", [jr.get_field(jr.get(l_edge), "other"), jr.JBool(True)])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m5__touching(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_other, l_started] = jargs
    case jr.truth(jr.call(jr.get_field(this, "current"), "containsKey_1", [l_other])) { True -> case jr.truth(jr.not(l_started)) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(this, "previous"), "containsKey_1", [l_other])) } False -> jr.JBool(False) }
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPhysicsContacts",
        "org.allbinary.game.canvas.GDPhysicsContacts",
        "Object",
        [],
        False,
        [#("previous", jr.JNull), #("current", jr.JNull)],
        [],
        [
            jr.Method("begin_1", ["Body"], False, c1_m3__begin), 
            jr.Method("sample_1", ["Body"], False, c1_m4__sample), 
            jr.Method("touching_2", ["Body", "boolean"], False, c1_m5__touching), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

