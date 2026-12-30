// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDMinimap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dots", jr.new("ArrayList", []))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDMinimap", "NONE", jr.new("GDMinimap", []))
    jr.JNull
}

fn c1_m22__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_follow, l_round, l_rotate, l_padding, l_range, l_speed, l_left, l_top, l_area_width, l_area_height, l_shift_x, l_shift_y, l_elapsed] = jargs
    let l_padding = jr.as_d(l_padding)
    let l_range = jr.as_d(l_range)
    let l_speed = jr.as_d(l_speed)
    let l_left = jr.as_d(l_left)
    let l_top = jr.as_d(l_top)
    let l_area_width = jr.as_d(l_area_width)
    let l_area_height = jr.as_d(l_area_height)
    let l_shift_x = jr.as_i(l_shift_x)
    let l_shift_y = jr.as_i(l_shift_y)
    let l_elapsed = jr.as_j(l_elapsed)
        jr.set_field(this, "used", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "width", jr.as_i(jr.get_field(jr.get_field(l_map, "gdObject"), "width")))
        jr.set_field(this, "height", jr.as_i(jr.get_field(jr.get_field(l_map, "gdObject"), "height")))
        jr.set_field(this, "shiftX", jr.as_i(l_shift_x))
        jr.set_field(this, "shiftY", jr.as_i(l_shift_y))
        jr.set_field(this, "follow", l_follow)
        jr.set_field(this, "round", l_round)
        jr.set_field(this, "rotate", l_rotate)
        jr.set_field(this, "speed", jr.as_d(l_speed))
        jr.set_field(this, "sweep", jr.as_d(jr.rem(jr.add(jr.get_field(this, "sweep"), jr.mul(jr.mul(jr.to_d(l_elapsed), l_speed), jr.JDouble(0.001))), jr.JDouble(360.0))))
        jr.set_field(this, "focusX", jr.as_d(jr.add(l_left, jr.div(l_area_width, jr.JDouble(2.0)))))
        jr.set_field(this, "focusY", jr.as_d(jr.add(l_top, jr.div(l_area_height, jr.JDouble(2.0)))))
        jr.set_field(this, "angle", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "radiusX", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.div(jr.to_d(jr.get_field(this, "width")), jr.JDouble(2.0)), l_padding)])))
        jr.set_field(this, "radiusY", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.div(jr.to_d(jr.get_field(this, "height")), jr.JDouble(2.0)), l_padding)])))
        jr.set_field(this, "scaleX", jr.as_d(jr.div(jr.get_field(this, "radiusX"), jr.call_static("Math", "max_2", [jr.JInt(1), case jr.truth(l_follow) { True -> l_range False -> jr.div(l_area_width, jr.JDouble(2.0)) }]))))
        jr.set_field(this, "scaleY", jr.as_d(jr.div(jr.get_field(this, "radiusY"), jr.call_static("Math", "max_2", [jr.JInt(1), case jr.truth(l_follow) { True -> l_range False -> jr.div(l_area_height, jr.JDouble(2.0)) }]))))
    jr.JNull
}

fn c1_m23__focus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_candidates] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "follow"))) { True -> jr.JBool(True) False -> jr.eq(jr.call(l_candidates, "size_0", []), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_target = jr.call(l_candidates, "get_1", [jr.JInt(0)])
            jr.set_field(this, "focusX", jr.as_d(jr.to_d(jr.sub(jr.add(jr.call(jr.get_field(l_target, "gdObject"), "CenterX_0", []), jr.get_field(this, "shiftX")), jr.get_field(l_target, "viewOriginX")))))
            jr.set_field(this, "focusY", jr.as_d(jr.to_d(jr.sub(jr.add(jr.call(jr.get_field(l_target, "gdObject"), "CenterY_0", []), jr.get_field(this, "shiftY")), jr.get_field(l_target, "viewOriginY")))))
            case jr.truth(jr.get_field(this, "rotate")) {
            True -> {
            jr.set_field(this, "angle", jr.as_d(jr.to_d(jr.neg(jr.call(jr.get_field(l_target, "gdObject"), "Angle_0", [])))))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m24__mark(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_color, l_shape, l_size, l_edge, l_rotate_marker] = jargs
    let l_size = jr.as_d(l_size)
        let l_rgb = jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_color]))
        let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [jr.get_field(this, "angle")])]))
        let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [jr.get_field(this, "angle")])]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_dx = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.add(jr.call(jr.get_field(l_layer, "gdObject"), "CenterX_0", []), jr.get_field(this, "shiftX")), jr.get_field(l_layer, "viewOriginX"))), jr.get_field(this, "focusX")))
            let l_dy = jr.as_d(jr.sub(jr.to_d(jr.sub(jr.add(jr.call(jr.get_field(l_layer, "gdObject"), "CenterY_0", []), jr.get_field(this, "shiftY")), jr.get_field(l_layer, "viewOriginY"))), jr.get_field(this, "focusY")))
            let l_x = jr.cell(jr.as_d(jr.mul(jr.sub(jr.mul(l_dx, l_cos), jr.mul(l_dy, l_sin)), jr.get_field(this, "scaleX"))))
            let l_y = jr.cell(jr.as_d(jr.mul(jr.add(jr.mul(l_dy, l_cos), jr.mul(l_dx, l_sin)), jr.get_field(this, "scaleY"))))
            let l_distance = jr.as_d(case jr.truth(jr.get_field(this, "round")) { True -> jr.call_static("Math", "hypot_2", [jr.div(jr.get(l_x), jr.get_field(this, "radiusX")), jr.div(jr.get(l_y), jr.get_field(this, "radiusY"))]) False -> jr.call_static("Math", "max_2", [jr.call_static("Math", "abs_1", [jr.div(jr.get(l_x), jr.get_field(this, "radiusX"))]), jr.call_static("Math", "abs_1", [jr.div(jr.get(l_y), jr.get_field(this, "radiusY"))])]) })
            case jr.truth(jr.gt(l_distance, jr.JDouble(1.0))) {
                True -> {
                case jr.truth(jr.not(l_edge)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.div(jv, l_distance) }, fn(jv) { jr.set(l_x, jv) })
                jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.div(jv, l_distance) }, fn(jv) { jr.set(l_y, jv) })
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.get_field(this, "used"), jr.call(jr.get_field(this, "dots"), "size_0", []))) {
                True -> {
                jr.call(jr.get_field(this, "dots"), "add_1", [jr.new_array("I", 1, [jr.JInt(6)])])
                Nil
            }
                False -> Nil
            }
            let l_dot = jr.call(jr.get_field(this, "dots"), "get_1", [jr.incr(fn() { jr.get_field(this, "used") }, fn(jv) { jr.set_field(this, "used", jv) }, 1, True)])
            jr.aset(l_dot, jr.JInt(0), jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get(l_x)]))))
            jr.aset(l_dot, jr.JInt(1), jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get(l_y)]))))
            jr.aset(l_dot, jr.JInt(2), jr.as_i(l_rgb))
            jr.aset(l_dot, jr.JInt(3), jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.div(l_size, jr.JDouble(2.0))]))])))
            jr.aset(l_dot, jr.JInt(4), jr.as_i(case jr.truth(jr.call(jr.JStr("Square"), "equals_1", [l_shape])) { True -> jr.JInt(4) False -> case jr.truth(jr.call(jr.JStr("Triangle"), "equals_1", [l_shape])) { True -> jr.JInt(3) False -> case jr.truth(jr.call(jr.JStr("Star"), "equals_1", [l_shape])) { True -> jr.JInt(10) False -> case jr.truth(jr.call(jr.JStr("Diamond"), "equals_1", [l_shape])) { True -> jr.JInt(8) False -> jr.JInt(0) } } } }))
            jr.aset(l_dot, jr.JInt(5), jr.as_i(jr.add(jr.to_i(jr.get_field(this, "angle")), case jr.truth(l_rotate_marker) { True -> jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", []) False -> jr.JInt(0) })))
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m25__finish(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "count", jr.as_i(jr.get_field(this, "used")))
    jr.JNull
}

fn c1_m26__line(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2, l_rgb] = jargs
    let l_x1 = jr.as_i(l_x1)
    let l_y1 = jr.as_i(l_y1)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
    let l_rgb = jr.as_i(l_rgb)
        let l_length = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "max_2", [jr.call_static("Math", "abs_1", [jr.sub(l_x2, l_x1)]), jr.call_static("Math", "abs_1", [jr.sub(l_y2, l_y1)])])]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.le(jr.get(l_i), l_length) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_x = jr.as_i(jr.add(l_x1, jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_f(jr.sub(l_x2, l_x1)), jr.to_f(jr.get(l_i))), jr.to_f(l_length))])))
            let l_y = jr.as_i(jr.add(l_y1, jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_f(jr.sub(l_y2, l_y1)), jr.to_f(jr.get(l_i))), jr.to_f(l_length))])))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.JInt(0))) { True -> jr.lt(l_x, jr.get_field(this, "width")) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.get_field(this, "height")) False -> jr.JBool(False) }) {
                True -> {
                jr.aset(jr.get_field(this, "pixels"), jr.add(jr.mul(l_y, jr.get_field(this, "width")), l_x), jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_rgb)))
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

fn c1_m27__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_left, l_top] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(jr.get_field(this, "width"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(jr.get_field(this, "height"), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "pixels")), jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height")))) {
            True -> {
            jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
            Nil
        }
            False -> {
            jr.call_static("Arrays", "fill_2", [jr.get_field(this, "pixels"), jr.JInt(0)])
            Nil
        }
        }
            let l_cx = jr.as_i(jr.div(jr.get_field(this, "width"), jr.JInt(2)))
            let l_cy = jr.as_i(jr.div(jr.get_field(this, "height"), jr.JInt(2)))
            case jr.truth(jr.ne(jr.get_field(this, "speed"), jr.JDouble(0.0))) {
            True -> {
            jr.call(this, "line_5", [l_cx, l_cy, jr.add(l_cx, jr.to_i(jr.mul(jr.get_field(this, "radiusX"), jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [jr.get_field(this, "sweep")])])))), jr.add(l_cy, jr.to_i(jr.mul(jr.get_field(this, "radiusY"), jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [jr.get_field(this, "sweep")])])))), jr.JInt(jr.wrap_i(0x55bb99))])
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get_field(this, "count")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_dot = jr.call(jr.get_field(this, "dots"), "get_1", [jr.get(l_i)])
            let l_x = jr.as_i(jr.add(l_cx, jr.aget(l_dot, jr.JInt(0))))
            let l_y = jr.as_i(jr.add(l_cy, jr.aget(l_dot, jr.JInt(1))))
            let l_r = jr.as_i(jr.aget(l_dot, jr.JInt(3)))
            case jr.truth(case jr.truth(jr.eq(jr.aget(l_dot, jr.JInt(4)), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.eq(jr.aget(l_dot, jr.JInt(4)), jr.JInt(4)) }) {
                True -> {
                {
                    let l_row = jr.cell(jr.as_i(jr.neg(l_r)))
                    jr.for_simple(fn() { jr.le(jr.get(l_row), l_r) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                    let l_extent = jr.as_i(case jr.truth(jr.eq(jr.aget(l_dot, jr.JInt(4)), jr.JInt(4))) { True -> l_r False -> jr.to_i(jr.call_static("Math", "sqrt_1", [jr.sub(jr.mul(l_r, l_r), jr.mul(jr.get(l_row), jr.get(l_row)))])) })
                    jr.call(this, "line_5", [jr.sub(l_x, l_extent), jr.add(l_y, jr.get(l_row)), jr.add(l_x, l_extent), jr.add(l_y, jr.get(l_row)), jr.aget(l_dot, jr.JInt(2))])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> {
                let l_sides = jr.as_i(case jr.truth(jr.eq(jr.aget(l_dot, jr.JInt(4)), jr.JInt(8))) { True -> jr.JInt(4) False -> jr.aget(l_dot, jr.JInt(4)) })
                let l_previous_x = jr.cell(jr.as_i(l_x))
                let l_previous_y = jr.cell(jr.as_i(l_y))
                {
                    let l_point = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.le(jr.get(l_point), l_sides) }, fn() { jr.incr(fn() { jr.get(l_point) }, fn(jv) { jr.set(l_point, jv) }, 1, True) Nil }, fn() {
                    let l_angle = jr.as_d(jr.call_static("Math", "toRadians_1", [jr.add(jr.to_d(jr.aget(l_dot, jr.JInt(5))), jr.div(jr.mul(jr.to_d(jr.get(l_point)), jr.JDouble(360.0)), jr.to_d(l_sides)))]))
                    let l_radius = jr.as_i(case jr.truth(case jr.truth(jr.eq(l_sides, jr.JInt(10))) { True -> jr.eq(jr.rem(jr.get(l_point), jr.JInt(2)), jr.JInt(1)) False -> jr.JBool(False) }) { True -> jr.div(l_r, jr.JInt(2)) False -> l_r })
                    let l_next_x = jr.as_i(jr.add(l_x, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_radius), jr.call_static("Math", "cos_1", [l_angle]))]))))
                    let l_next_y = jr.as_i(jr.add(l_y, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_radius), jr.call_static("Math", "sin_1", [l_angle]))]))))
                    case jr.truth(jr.gt(jr.get(l_point), jr.JInt(0))) {
                        True -> {
                        jr.call(this, "line_5", [jr.get(l_previous_x), jr.get(l_previous_y), l_next_x, l_next_y, jr.aget(l_dot, jr.JInt(2))])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_previous_x, jr.as_i(l_next_x))
                    jr.set(l_previous_y, jr.as_i(l_next_y))
                    Nil
                })
                    Nil
                }
                Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "width"), l_left, l_top, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDMinimap",
        "org.allbinary.game.layer.GDMinimap",
        "Object",
        [],
        False,
        [#("dots", jr.JNull), #("pixels", jr.JNull), #("used", jr.JInt(0)), #("count", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("shiftX", jr.JInt(0)), #("shiftY", jr.JInt(0)), #("follow", jr.JBool(False)), #("round", jr.JBool(False)), #("rotate", jr.JBool(False)), #("sweep", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("focusX", jr.JDouble(0.0)), #("focusY", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("radiusX", jr.JDouble(0.0)), #("radiusY", jr.JDouble(0.0)), #("scaleX", jr.JDouble(0.0)), #("scaleY", jr.JDouble(0.0))],
        [#("NONE", jr.JNull)],
        [
            jr.Method("begin_14", ["GDGameLayer", "boolean", "boolean", "boolean", "double", "double", "double", "double", "double", "double", "double", "int", "int", "long"], False, c1_m22__begin), 
            jr.Method("focus_1", ["BasicArrayList"], False, c1_m23__focus), 
            jr.Method("mark_6", ["BasicArrayList", "String", "String", "double", "boolean", "boolean"], False, c1_m24__mark), 
            jr.Method("finish_0", [], False, c1_m25__finish), 
            jr.Method("line_5", ["int", "int", "int", "int", "int"], False, c1_m26__line), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m27__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

