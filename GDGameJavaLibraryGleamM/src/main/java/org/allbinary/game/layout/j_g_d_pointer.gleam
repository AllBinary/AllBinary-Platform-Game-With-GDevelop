// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPointer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "visible", jr.JBool(True))
    jr.set_field(this, "latestButton", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDPointer", "instance", jr.new("GDPointer", []))
    jr.JNull
}

fn c1_m4__watchbuttons(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m5__recordbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_button] = jargs
    let l_button = jr.as_i(l_button)
        jr.set_field(this, "latestButton", jr.as_i(l_button))
    jr.JNull
}

fn c1_m6__latestbutton(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "latestButton"))
}

fn c1_m7__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDPointer", "instance")
}

fn c1_m8__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pointer] = jargs
        jr.set_static("GDPointer", "instance", l_pointer)
    jr.JNull
}

fn c1_m9__setvisible(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_show] = jargs
        case jr.truth(jr.ne(jr.get_field(this, "visible"), l_show)) {
            True -> {
            jr.set_field(this, "visible", l_show)
            jr.call(this, "updateCursor_1", [l_show])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m10__updatecursor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_show] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPointer",
        "org.allbinary.game.layout.GDPointer",
        "Object",
        [],
        False,
        [#("visible", jr.JBool(False)), #("latestButton", jr.JInt(0))],
        [#("instance", jr.JNull)],
        [
            jr.Method("watchButtons_0", [], False, c1_m4__watchbuttons), 
            jr.Method("recordButton_1", ["int"], False, c1_m5__recordbutton), 
            jr.Method("latestButton_0", [], False, c1_m6__latestbutton), 
            jr.Method("getInstance_0", [], True, c1_m7__getinstance), 
            jr.Method("install_1", ["GDPointer"], True, c1_m8__install), 
            jr.Method("setVisible_1", ["boolean"], False, c1_m9__setvisible), 
            jr.Method("updateCursor_1", ["boolean"], False, c1_m10__updatecursor), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

