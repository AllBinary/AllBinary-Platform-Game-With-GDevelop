// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDSceneGlobals

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "instructions", jr.new("GDInstructionState", []))
    jr.set_field(this, "anyKeyProcessorArray", jr.new_array("L", 1, [jr.JInt(1)]))
    jr.set_field(this, "inputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.set_field(this, "unmappedInputProcessorArray", jr.new_array("L", 1, [jr.get_field(jr.call_static("InputFactory", "getInstance_0", []), "MAX")]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSceneGlobals", "ACTIVE", jr.new("ThreadLocal", []))
    jr.JNull
}

fn c1_m3__hascurrent(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.ne(jr.call(jr.get_static("GDSceneGlobals", "ACTIVE"), "get_0", []), jr.JNull)
}

fn c1_m4__deactivate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.call(jr.get_static("GDSceneGlobals", "ACTIVE"), "get_0", []), this)) {
            True -> {
            jr.call(jr.get_static("GDSceneGlobals", "ACTIVE"), "remove_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m5__current(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_globals = jr.call(jr.get_static("GDSceneGlobals", "ACTIVE"), "get_0", [])
        case jr.truth(jr.eq(l_globals, jr.JNull)) {
            True -> {
            jr.throw(jr.new("IllegalStateException", [jr.JStr("No active GDevelop scene")]))
            Nil
        }
            False -> Nil
        }
    l_globals
}

fn c1_m6__activate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_static("GDSceneGlobals", "ACTIVE"), "set_1", [this])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSceneGlobals",
        "org.allbinary.game.canvas.GDSceneGlobals",
        "Object",
        [],
        False,
        [#("instructions", jr.JNull), #("anyKeyProcessorArray", jr.JNull), #("inputProcessorArray", jr.JNull), #("unmappedInputProcessorArray", jr.JNull)],
        [#("ACTIVE", jr.JNull)],
        [
            jr.Method("hasCurrent_0", [], True, c1_m3__hascurrent), 
            jr.Method("deactivate_0", [], False, c1_m4__deactivate), 
            jr.Method("current_0", [], True, c1_m5__current), 
            jr.Method("activate_0", [], False, c1_m6__activate), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSceneGlobals$VariablePoint

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "X", jr.as_d(l_x))
            jr.set_field(this, "Y", jr.as_d(l_y))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSceneGlobals$VariablePoint",
        "org.allbinary.game.canvas.GDSceneGlobals$VariablePoint",
        "Object",
        [],
        False,
        [#("X", jr.JDouble(0.0)), #("Y", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_2", ["double", "double"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

