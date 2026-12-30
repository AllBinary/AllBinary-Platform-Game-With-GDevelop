// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRelativePointer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "touchSpeed", jr.as_d(jr.get_static("GDRelativePointer", "DEFAULT_TOUCH_SPEED")))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m12__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "active")
}

fn c1_m13__request(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mouse_x, l_mouse_y] = jargs
    let l_mouse_x = jr.as_i(l_mouse_x)
    let l_mouse_y = jr.as_i(l_mouse_y)
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "active")) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "active", jr.JBool(True))
            jr.set_field(this, "releaseWithContact", jr.get_field(this, "contact"))
            case jr.truth(jr.not(jr.get_field(this, "contact"))) {
            True -> {
            jr.set_field(this, "x", jr.as_i(l_mouse_x))
            jr.set_field(this, "y", jr.as_i(l_mouse_y))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "sampled", jr.JBool(True))
            jr.set_field(this, "dx", jr.as_d(jr.JDouble(0.0)))
            jr.set_field(this, "dy", jr.as_d(jr.JDouble(0.0)))
        jr.JNull
    })
}

fn c1_m14__exit(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "active", jr.JBool(False))
        jr.set_field(this, "releaseWithContact", jr.JBool(False))
        jr.set_field(this, "dx", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "dy", jr.as_d(jr.JDouble(0.0)))
    jr.JNull
}

fn c1_m15__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "exit_0", [])
        jr.set_field(this, "contact", jr.JBool(False))
        jr.set_field(this, "sampled", jr.JBool(False))
        jr.set_field(this, "touchSpeed", jr.as_d(jr.get_static("GDRelativePointer", "DEFAULT_TOUCH_SPEED")))
    jr.JNull
}

fn c1_m16__pressed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_point] = jargs
    let l_id = jr.as_i(l_id)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.get_field(this, "contact")) { True -> jr.ne(jr.get_field(this, "contactId"), l_id) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "contact", jr.JBool(True))
            jr.set_field(this, "contactId", jr.as_i(l_id))
            jr.set_field(this, "x", jr.as_i(jr.call(l_point, "getX_0", [])))
            jr.set_field(this, "y", jr.as_i(jr.call(l_point, "getY_0", [])))
            jr.set_field(this, "sampled", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m17__moved(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_point, l_ended] = jargs
    let l_id = jr.as_i(l_id)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "contact"))) { True -> jr.JBool(True) False -> jr.ne(l_id, jr.get_field(this, "contactId")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "active")) {
            True -> {
            jr.compound(fn() { jr.get_field(this, "dx") }, fn(jv) { jr.add(jv, jr.mul(jr.sub(jr.call(l_point, "getX_0", []), jr.get_field(this, "x")), jr.get_field(this, "touchSpeed"))) }, fn(jv) { jr.set_field(this, "dx", jv) })
            jr.compound(fn() { jr.get_field(this, "dy") }, fn(jv) { jr.add(jv, jr.mul(jr.sub(jr.call(l_point, "getY_0", []), jr.get_field(this, "y")), jr.get_field(this, "touchSpeed"))) }, fn(jv) { jr.set_field(this, "dy", jv) })
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "x", jr.as_i(jr.call(l_point, "getX_0", [])))
            jr.set_field(this, "y", jr.as_i(jr.call(l_point, "getY_0", [])))
            jr.set_field(this, "sampled", jr.JBool(True))
            case jr.truth(l_ended) {
            True -> {
            jr.set_field(this, "contact", jr.JBool(False))
            case jr.truth(jr.get_field(this, "releaseWithContact")) {
                True -> {
                jr.call(this, "exit_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m18__hover(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_mouse_x, l_mouse_y] = jargs
    let l_mouse_x = jr.as_i(l_mouse_x)
    let l_mouse_y = jr.as_i(l_mouse_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "active"))) { True -> jr.JBool(True) False -> jr.get_field(this, "contact") }) { True -> jr.JBool(True) False -> jr.get_field(this, "sampled") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "dx") }, fn(jv) { jr.add(jv, jr.to_d(jr.sub(l_mouse_x, jr.get_field(this, "x")))) }, fn(jv) { jr.set_field(this, "dx", jv) })
            jr.compound(fn() { jr.get_field(this, "dy") }, fn(jv) { jr.add(jv, jr.to_d(jr.sub(l_mouse_y, jr.get_field(this, "y")))) }, fn(jv) { jr.set_field(this, "dy", jv) })
            jr.set_field(this, "x", jr.as_i(l_mouse_x))
            jr.set_field(this, "y", jr.as_i(l_mouse_y))
            jr.set_field(this, "sampled", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m19__finishframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "sampled", jr.JBool(False))
        jr.set_field(this, "dx", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "dy", jr.as_d(jr.JDouble(0.0)))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRelativePointer",
        "org.allbinary.game.canvas.GDRelativePointer",
        "Object",
        [],
        False,
        [#("active", jr.JBool(False)), #("contact", jr.JBool(False)), #("releaseWithContact", jr.JBool(False)), #("contactId", jr.JInt(0)), #("x", jr.JInt(0)), #("y", jr.JInt(0)), #("sampled", jr.JBool(False)), #("dx", jr.JDouble(0.0)), #("dy", jr.JDouble(0.0)), #("touchSpeed", jr.JDouble(0.0))],
        [#("DEFAULT_TOUCH_SPEED", jr.as_d(jr.JDouble(2.0)))],
        [
            jr.Method("active_0", [], False, c1_m12__active), 
            jr.Method("request_2", ["int", "int"], False, c1_m13__request), 
            jr.Method("exit_0", [], False, c1_m14__exit), 
            jr.Method("reset_0", [], False, c1_m15__reset), 
            jr.Method("pressed_2", ["int", "GPoint"], False, c1_m16__pressed), 
            jr.Method("moved_3", ["int", "GPoint", "boolean"], False, c1_m17__moved), 
            jr.Method("hover_2", ["int", "int"], False, c1_m18__hover), 
            jr.Method("finishFrame_0", [], False, c1_m19__finishframe), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

