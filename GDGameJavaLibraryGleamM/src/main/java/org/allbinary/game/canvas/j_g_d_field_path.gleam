// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFieldPath

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "x", jr.new_array("D", 1, [jr.JInt(32)]))
    jr.set_field(this, "y", jr.new_array("D", 1, [jr.JInt(32)]))
    jr.set_field(this, "frame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m16__append(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        case jr.truth(jr.eq(jr.get_field(this, "count"), jr.alen(jr.get_field(this, "x")))) {
            True -> {
            jr.set_field(this, "x", jr.call_static("Arrays", "copyOf_2", [jr.get_field(this, "x"), jr.mul(jr.get_field(this, "count"), jr.JInt(2))]))
            jr.set_field(this, "y", jr.call_static("Arrays", "copyOf_2", [jr.get_field(this, "y"), jr.mul(jr.get_field(this, "count"), jr.JInt(2))]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.gt(jr.get_field(this, "count"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "length", jr.as_i(jr.to_i(jr.add(jr.get_field(this, "length"), jr.call_static("Math", "hypot_2", [jr.sub(jr.aget(jr.get_field(this, "x"), jr.sub(jr.get_field(this, "count"), jr.JInt(1))), l_x), jr.sub(jr.aget(jr.get_field(this, "y"), jr.sub(jr.get_field(this, "count"), jr.JInt(1))), l_y)])))))
            Nil
        }
            False -> Nil
        }
        jr.aset(jr.get_field(this, "x"), jr.get_field(this, "count"), jr.as_d(l_x))
        jr.aset(jr.get_field(this, "y"), jr.get_field(this, "count"), jr.as_d(l_y))
        jr.incr(fn() { jr.get_field(this, "count") }, fn(jv) { jr.set_field(this, "count", jv) }, 1, True)
    jr.JNull
}

fn c1_m17__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.set_field(this, "start", jr.JBool(False))
        jr.set_field(this, "vertex", jr.JBool(False))
        jr.set_field(this, "done", jr.JBool(False))
        jr.set_field(this, "drawing", l_down)
        jr.set_field(this, "count", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "length", jr.as_i(jr.JInt(0)))
        case jr.truth(l_down) {
            True -> {
            jr.call(this, "append_2", [l_x, l_y])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame, l_down, l_x, l_y] = jargs
    let l_frame = jr.as_j(l_frame)
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "frame"), l_frame)) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "frame", jr.as_j(l_frame))
            jr.set_field(this, "start", jr.JBool(False))
            jr.set_field(this, "vertex", jr.JBool(False))
            jr.set_field(this, "done", jr.JBool(False))
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "drawing"))) { True -> l_down False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "reset_3", [jr.JBool(True), l_x, l_y])
            jr.set_field(this, "start", jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.get_field(this, "drawing")) {
            True -> {
            let l_last = jr.as_i(jr.sub(jr.get_field(this, "count"), jr.JInt(1)))
            case jr.truth(case jr.truth(jr.ne(jr.call_static("Math", "floor_1", [jr.div(l_x, jr.get_field(this, "width"))]), jr.call_static("Math", "floor_1", [jr.div(jr.aget(jr.get_field(this, "x"), l_last), jr.get_field(this, "width"))]))) { True -> jr.JBool(True) False -> jr.ne(jr.call_static("Math", "floor_1", [jr.div(l_y, jr.get_field(this, "height"))]), jr.call_static("Math", "floor_1", [jr.div(jr.aget(jr.get_field(this, "y"), l_last), jr.get_field(this, "height"))])) }) {
                True -> {
                jr.call(this, "append_2", [l_x, l_y])
                jr.set_field(this, "vertex", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(l_down)) {
                True -> {
                jr.set_field(this, "drawing", jr.JBool(False))
                jr.set_field(this, "done", jr.ge(jr.to_d(jr.get_field(this, "length")), jr.get_field(this, "minimumLength")))
                jr.set_field(this, "vertex", jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m19__condition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::PathIsStarted")])) {
            True -> {
            jr.ret(jr.get_field(this, "start"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::VertexIsAdded")])) {
            True -> {
            jr.ret(jr.get_field(this, "vertex"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::PathIsDone")])) {
            True -> {
            jr.ret(jr.get_field(this, "done"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::IsDrawingPath")])) {
            True -> {
            jr.ret(jr.get_field(this, "drawing"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::PathIsLongEnough")])) {
            True -> {
            jr.ret(jr.ge(jr.to_d(jr.get_field(this, "length")), jr.get_field(this, "minimumLength")))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("::HasIntersection")])) {
            True -> {
            jr.ret(jr.call(this, "crossed_0", []))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m20__crossed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_last = jr.as_i(jr.sub(jr.get_field(this, "count"), jr.JInt(1)))
            case jr.truth(jr.lt(l_last, jr.JInt(3))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_ax = jr.as_d(jr.aget(jr.get_field(this, "x"), jr.sub(l_last, jr.JInt(1))))
            let l_ay = jr.as_d(jr.aget(jr.get_field(this, "y"), jr.sub(l_last, jr.JInt(1))))
            let l_dx = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "x"), l_last), l_ax))
            let l_dy = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "y"), l_last), l_ay))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.sub(l_last, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_ex = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "x"), jr.get(l_i)), jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1)))))
            let l_ey = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "y"), jr.get(l_i)), jr.aget(jr.get_field(this, "y"), jr.sub(jr.get(l_i), jr.JInt(1)))))
            let l_divisor = jr.as_d(jr.sub(jr.mul(l_dx, l_ey), jr.mul(l_dy, l_ex)))
            case jr.truth(jr.eq(l_divisor, jr.JDouble(0.0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_ux = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1))), l_ax))
            let l_uy = jr.as_d(jr.sub(jr.aget(jr.get_field(this, "y"), jr.sub(jr.get(l_i), jr.JInt(1))), l_ay))
            let l_t = jr.as_d(jr.div(jr.sub(jr.mul(l_ux, l_ey), jr.mul(l_uy, l_ex)), l_divisor))
            let l_u = jr.as_d(jr.div(jr.sub(jr.mul(l_ux, l_dy), jr.mul(l_uy, l_dx)), l_divisor))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_t, jr.JDouble(0.0))) { True -> jr.le(l_t, jr.JDouble(1.0)) False -> jr.JBool(False) }) { True -> jr.ge(l_u, jr.JDouble(0.0)) False -> jr.JBool(False) }) { True -> jr.le(l_u, jr.JDouble(1.0)) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(this, "hitX", jr.as_d(jr.add(l_ax, jr.mul(l_t, l_dx))))
                jr.set_field(this, "hitY", jr.as_d(jr.add(l_ay, jr.mul(l_t, l_dy))))
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m21__intersects(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_field, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.le(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_px = jr.as_d(case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "count"))) { True -> l_x False -> jr.aget(jr.get_field(this, "x"), jr.get(l_i)) })
            let l_py = jr.as_d(case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "count"))) { True -> l_y False -> jr.aget(jr.get_field(this, "y"), jr.get(l_i)) })
            case jr.truth(jr.call(l_field, "contains_2", [l_px, l_py])) {
                True -> {
                jr.set_field(this, "hitX", jr.as_d(l_px))
                jr.set_field(this, "hitY", jr.as_d(l_py))
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m22__deposit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_field] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.call(l_field, "stroke_7", [jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1))), jr.aget(jr.get_field(this, "y"), jr.sub(jr.get(l_i), jr.JInt(1))), jr.aget(jr.get_field(this, "x"), jr.get(l_i)), jr.aget(jr.get_field(this, "y"), jr.get(l_i)), jr.JInt(10), jr.JDouble(1.5), jr.JBool(False)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m23__display(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            case jr.truth(jr.not(jr.instance_of(jr.get_field(l_layer, "primitiveDrawing"), "GDPrimitiveDrawing"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_painter = jr.get_field(l_layer, "primitiveDrawing")
            jr.call(l_painter, "clearShapes_0", [])
            case jr.truth(jr.not(jr.get_field(this, "drawing"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.le(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_px = jr.as_d(case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "count"))) { True -> l_x False -> jr.aget(jr.get_field(this, "x"), jr.get(l_i)) })
            let l_py = jr.as_d(case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "count"))) { True -> l_y False -> jr.aget(jr.get_field(this, "y"), jr.get(l_i)) })
            jr.call(l_painter, "draw_6", [jr.JBool(False), jr.sub(jr.to_i(jr.aget(jr.get_field(this, "x"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.to_i(jr.aget(jr.get_field(this, "y"), jr.sub(jr.get(l_i), jr.JInt(1)))), jr.call(l_layer, "getYP_0", [])), jr.sub(jr.to_i(l_px), jr.call(l_layer, "getXP_0", [])), jr.sub(jr.to_i(l_py), jr.call(l_layer, "getYP_0", [])), jr.JInt(4)])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_jinit15(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_minimum_length] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    let l_minimum_length = jr.as_d(l_minimum_length)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "width", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), l_width])))
        jr.set_field(this, "height", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), l_height])))
        jr.set_field(this, "minimumLength", jr.as_d(l_minimum_length))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFieldPath",
        "org.allbinary.game.canvas.GDFieldPath",
        "Object",
        [],
        False,
        [#("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0)), #("minimumLength", jr.JDouble(0.0)), #("x", jr.JNull), #("y", jr.JNull), #("count", jr.JInt(0)), #("frame", jr.JLong(0)), #("length", jr.JDouble(0.0)), #("start", jr.JBool(False)), #("vertex", jr.JBool(False)), #("done", jr.JBool(False)), #("drawing", jr.JBool(False)), #("hitX", jr.JDouble(0.0)), #("hitY", jr.JDouble(0.0))],
        [],
        [
            jr.Method("append_2", ["double", "double"], False, c1_m16__append), 
            jr.Method("reset_3", ["boolean", "double", "double"], False, c1_m17__reset), 
            jr.Method("step_4", ["long", "boolean", "double", "double"], False, c1_m18__step), 
            jr.Method("condition_1", ["String"], False, c1_m19__condition), 
            jr.Method("crossed_0", [], False, c1_m20__crossed), 
            jr.Method("intersects_3", ["GDMarchingField", "double", "double"], False, c1_m21__intersects), 
            jr.Method("deposit_1", ["GDMarchingField"], False, c1_m22__deposit), 
            jr.Method("display_3", ["GDGameLayer", "double", "double"], False, c1_m23__display), 
            jr.Method("jinit_3", ["double", "double", "double"], False, c1_jinit15)],
        c1_jfields,
        c1_jclinit,
    )
}

