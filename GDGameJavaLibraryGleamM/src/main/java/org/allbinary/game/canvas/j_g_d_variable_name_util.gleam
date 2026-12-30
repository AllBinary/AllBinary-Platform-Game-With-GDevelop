// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDVariableNameUtil

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "NOT_FOUND", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDVariableNameUtil", "instance", jr.new("GDVariableNameUtil", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDVariableNameUtil", "instance")
}

fn c1_m5__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    let l_old = jr.as_i(l_old)
    jr.as_i(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "intValue_0", []) False -> l_old })
}

fn c1_m6__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    let l_old = jr.as_j(l_old)
    jr.as_j(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "longValue_0", []) False -> l_old })
}

fn c1_m7__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    let l_old = jr.as_f(l_old)
    jr.as_f(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "floatValue_0", []) False -> l_old })
}

fn c1_m8__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    let l_old = jr.as_d(l_old)
    jr.as_d(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.call(l_value, "doubleValue_0", []) False -> l_old })
}

fn c1_m9__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    case jr.truth(jr.instance_of(l_value, "Boolean")) { True -> jr.call(l_value, "booleanValue_0", []) False -> l_old }
}

fn c1_m10__arrayvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_current, l_value] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.ne(l_value, jr.JNull)) { True -> jr.eq(jr.call(l_current, "getClass_0", []), jr.call(l_value, "getClass_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(l_value)
            Nil
        }
            False -> Nil
        }
            jr.ret(l_current)
        jr.JNull
    })
}

fn c1_m11__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value] = jargs
    jr.call(l_value, "toString_0", [])
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDVariableNameUtil",
        "org.allbinary.game.canvas.GDVariableNameUtil",
        "Object",
        [],
        False,
        [#("NOT_FOUND", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("convert_2", ["int", "Object"], False, c1_m5__convert), 
            jr.Method("convert_2", ["long", "Object"], False, c1_m6__convert), 
            jr.Method("convert_2", ["float", "Object"], False, c1_m7__convert), 
            jr.Method("convert_2", ["double", "Object"], False, c1_m8__convert), 
            jr.Method("convert_2", ["boolean", "Object"], False, c1_m9__convert), 
            jr.Method("arrayValue_2", ["Object", "Object"], False, c1_m10__arrayvalue), 
            jr.Method("convert_2", ["String", "Object"], False, c1_m11__convert), 
            jr.Method("jinit_0", [], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

