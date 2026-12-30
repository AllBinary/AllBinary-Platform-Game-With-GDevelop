// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDViewControl

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "thickness", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "filledWidth", jr.as_i(jr.JInt(-1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDViewControl", "EMPTY", jr.new("GDViewControl", []))
    jr.JNull
}

fn c1_m14__meter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_maximum, l_value] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_maximum = jr.as_d(l_maximum)
    let l_value = jr.as_d(l_value)
        case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_width, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.lt(l_height, jr.JInt(1)) }) { True -> jr.JBool(True) False -> jr.gt(l_width, jr.JInt(4096)) }) { True -> jr.JBool(True) False -> jr.gt(l_height, jr.JInt(4096)) }) { True -> jr.JBool(True) False -> jr.gt(jr.mul(l_width, l_height), jr.JInt(4194304)) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid continuous bar dimensions")]))
            Nil
        }
            False -> Nil
        }
        jr.call(this, "slider_8", [l_width, l_height, jr.JInt(1), jr.JInt(jr.wrap_i(0x1877d3)), jr.JInt(0), l_maximum, jr.JInt(0), l_value])
        jr.set_field(this, "readOnly", jr.JBool(True))
        jr.set_field(this, "topAligned", jr.JBool(True))
    jr.JNull
}

fn c1_m15__maximum(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "high"))
}

fn c1_m16__ismeter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "topAligned")
}

fn c1_m25__parsecolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tint] = jargs
    jr.as_i(jr.call_static("GDRichText", "rgb_1", [jr.call(l_tint, "replace_2", [jr.JStr(" "), jr.JStr("")])]))
}

fn c1_m26__slider(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_length, l_height, l_thumb, l_tint, l_minimum, l_maximum, l_interval, l_initial] = jargs
    let l_length = jr.as_i(l_length)
    let l_height = jr.as_i(l_height)
    let l_thumb = jr.as_i(l_thumb)
    let l_tint = jr.as_i(l_tint)
    let l_minimum = jr.as_d(l_minimum)
    let l_maximum = jr.as_d(l_maximum)
    let l_interval = jr.as_d(l_interval)
    let l_initial = jr.as_d(l_initial)
        jr.set_field(this, "width", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), l_length])))
        jr.set_field(this, "trackHeight", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), l_height])))
        jr.set_field(this, "size", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), l_thumb])))
        jr.set_field(this, "color", jr.as_i(l_tint))
        jr.set_field(this, "low", jr.as_d(l_minimum))
        jr.set_field(this, "high", jr.as_d(l_maximum))
        jr.set_field(this, "spacing", jr.as_d(l_interval))
        jr.call(this, "setValue_1", [l_initial])
    jr.JNull
}

fn c1_m27__checkbox(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_side, l_tint, l_initial] = jargs
    let l_side = jr.as_i(l_side)
    let l_tint = jr.as_i(l_tint)
        jr.set_field(this, "checkbox", jr.JBool(True))
        jr.set_field(this, "color", jr.as_i(l_tint))
        jr.set_field(this, "size", jr.as_i(l_side))
        jr.set_field(this, "checked", l_initial)
    jr.JNull
}

fn c1_m28__setchecked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
        jr.set_field(this, "checked", l_value)
    jr.JNull
}

fn c1_m29__setreadonly(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_read_only] = jargs
        jr.set_field(this, "readOnly", l_read_only)
    jr.JNull
}

fn c1_m30__checked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "checked")
}

fn c1_m31__setvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_next] = jargs
    let l_next = jr.as_d(l_next)
        jr.set_field(this, "value", jr.as_d(jr.call_static("Math", "min_2", [jr.get_field(this, "high"), jr.call_static("Math", "max_2", [jr.get_field(this, "low"), l_next])])))
    jr.JNull
}

fn c1_m32__setmaximum(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_maximum] = jargs
    let l_maximum = jr.as_d(l_maximum)
        jr.set_field(this, "high", jr.as_d(jr.call_static("Math", "max_2", [jr.get_field(this, "low"), l_maximum])))
        jr.call(this, "setValue_1", [jr.get_field(this, "value")])
    jr.JNull
}

fn c1_m33__value(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "value"))
}

fn c1_m34__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "readOnly")) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "checkbox")) {
            True -> {
            jr.ret(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.JInt(0))) { True -> jr.ge(l_y, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(l_x, jr.get_field(this, "size")) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.get_field(this, "size")) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "border"))) { True -> jr.ge(l_x, jr.div(jr.neg(jr.get_field(this, "size")), jr.JInt(2))) False -> jr.JBool(False) }) { True -> jr.le(l_x, jr.add(jr.get_field(this, "width"), jr.div(jr.get_field(this, "size"), jr.JInt(2)))) False -> jr.JBool(False) }) { True -> jr.le(jr.call_static("Math", "abs_1", [l_y]), jr.get_field(this, "size")) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m35__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_press] = jargs
    let l_x = jr.as_i(l_x)
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "readOnly")) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "checkbox")) {
            True -> {
            case jr.truth(l_press) {
                True -> {
                jr.set_field(this, "checked", jr.not(jr.get_field(this, "checked")))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_offset = jr.as_d(jr.div(jr.mul(jr.to_d(l_x), jr.sub(jr.get_field(this, "high"), jr.get_field(this, "low"))), jr.to_d(jr.get_field(this, "width"))))
            case jr.truth(jr.gt(jr.get_field(this, "spacing"), jr.JDouble(0.0))) {
            True -> {
            let l_ticks = jr.as_j(jr.call_static("Math", "round_1", [jr.div(l_offset, jr.get_field(this, "spacing"))]))
            let l_inverse = jr.as_d(jr.div(jr.JDouble(1.0), jr.get_field(this, "spacing")))
            jr.call(this, "setValue_1", [jr.add(jr.get_field(this, "low"), case jr.truth(jr.eq(l_inverse, jr.call_static("Math", "rint_1", [l_inverse]))) { True -> jr.div(jr.to_d(l_ticks), l_inverse) False -> jr.mul(jr.to_d(l_ticks), jr.get_field(this, "spacing")) })])
            Nil
        }
            False -> {
            jr.call(this, "setValue_1", [jr.add(jr.get_field(this, "low"), l_offset)])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m36__rectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2, l_tint] = jargs
    let l_x1 = jr.as_i(l_x1)
    let l_y1 = jr.as_i(l_y1)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
    let l_tint = jr.as_i(l_tint)
        jr.set_field(this, "border", jr.JBool(True))
        jr.set_field(this, "drawBorder", jr.JBool(True))
        jr.set_field(this, "left", jr.as_i(l_x1))
        jr.set_field(this, "top", jr.as_i(l_y1))
        jr.set_field(this, "right", jr.as_i(l_x2))
        jr.set_field(this, "bottom", jr.as_i(l_y2))
        jr.set_field(this, "color", jr.as_i(l_tint))
    jr.JNull
}

fn c1_m37__beginframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "drawBorder", jr.JBool(False))
    jr.JNull
}

fn c1_m41__paintmeter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_filled = jr.as_i(case jr.truth(jr.gt(jr.get_field(this, "high"), jr.get_field(this, "low"))) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.sub(jr.get_field(this, "value"), jr.get_field(this, "low"))), jr.sub(jr.get_field(this, "high"), jr.get_field(this, "low")))])) False -> jr.JInt(0) })
        let l_length = jr.as_i(jr.mul(jr.get_field(this, "width"), jr.get_field(this, "trackHeight")))
        case jr.truth(case jr.truth(case jr.truth(jr.ne(l_length, jr.alen(jr.get_field(this, "pixels")))) { True -> jr.JBool(True) False -> jr.ne(l_filled, jr.get_field(this, "filledWidth")) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "lineColor"), jr.get_field(this, "color")) }) {
            True -> {
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "pixels")), l_length)) {
                True -> {
                jr.set_field(this, "pixels", jr.new_array("I", 1, [l_length]))
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "lineColor", jr.as_i(jr.get_field(this, "color")))
            jr.set_field(this, "filledWidth", jr.as_i(l_filled))
            let l_paint = jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "color")))
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), jr.get_field(this, "width")) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.get_field(this, "pixels"), jr.get(l_column), jr.as_i(case jr.truth(jr.lt(jr.get(l_column), l_filled)) { True -> l_paint False -> jr.JInt(jr.wrap_i(0x609ba9b8)) }))
                Nil
            })
                Nil
            }
            {
                let l_offset = jr.cell(jr.as_i(jr.get_field(this, "width")))
                jr.for_simple(fn() { jr.lt(jr.get(l_offset), l_length) }, fn() { jr.compound(fn() { jr.get(l_offset) }, fn(jv) { jr.add(jv, jr.get_field(this, "width")) }, fn(jv) { jr.set(l_offset, jv) }) Nil }, fn() {
                jr.call_static("System", "arraycopy_5", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "pixels"), jr.get(l_offset), jr.get_field(this, "width")])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "width"), l_x, case jr.truth(jr.get_field(this, "topAligned")) { True -> l_y False -> jr.sub(l_y, jr.div(jr.get_field(this, "trackHeight"), jr.JInt(2))) }, jr.get_field(this, "width"), jr.get_field(this, "trackHeight"), jr.JBool(True)])
    jr.JNull
}

fn c1_m42__edge(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            let l_left = jr.as_i(jr.call_static("Math", "max_2", [l_x, jr.call(l_graphics, "getClipX_0", [])]))
            let l_top = jr.as_i(jr.call_static("Math", "max_2", [l_y, jr.call(l_graphics, "getClipY_0", [])]))
            let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_x, l_width), jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", []))]))
            let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_y, l_height), jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", []))]))
            case jr.truth(case jr.truth(jr.ge(l_left, l_right)) { True -> jr.JBool(True) False -> jr.ge(l_top, l_bottom) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_length = jr.as_i(jr.mul(jr.sub(l_right, l_left), jr.sub(l_bottom, l_top)))
            case jr.truth(case jr.truth(jr.gt(l_length, jr.alen(jr.get_field(this, "pixels")))) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "lineColor"), jr.get_field(this, "color")) }) {
            True -> {
            jr.set_field(this, "pixels", jr.new_array("I", 1, [l_length]))
            jr.set_field(this, "lineColor", jr.as_i(jr.get_field(this, "color")))
            jr.call_static("Arrays", "fill_2", [jr.get_field(this, "pixels"), jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "color"))])
            Nil
        }
            False -> Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.sub(l_right, l_left), l_left, l_top, jr.sub(l_right, l_left), jr.sub(l_bottom, l_top), jr.JBool(True)])
        jr.JNull
    })
}

fn c1_m43__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "border")) {
            True -> {
            case jr.truth(jr.get_field(this, "drawBorder")) {
                True -> {
                let l_width = jr.as_i(jr.sub(jr.get_field(this, "right"), jr.get_field(this, "left")))
                let l_height = jr.as_i(jr.sub(jr.get_field(this, "bottom"), jr.get_field(this, "top")))
                jr.call(this, "edge_5", [l_graphics, jr.add(l_x, jr.get_field(this, "left")), jr.add(l_y, jr.get_field(this, "top")), l_width, jr.get_field(this, "thickness")])
                jr.call(this, "edge_5", [l_graphics, jr.add(l_x, jr.get_field(this, "left")), jr.sub(jr.add(l_y, jr.get_field(this, "bottom")), jr.get_field(this, "thickness")), l_width, jr.get_field(this, "thickness")])
                jr.call(this, "edge_5", [l_graphics, jr.add(l_x, jr.get_field(this, "left")), jr.add(l_y, jr.get_field(this, "top")), jr.get_field(this, "thickness"), l_height])
                jr.call(this, "edge_5", [l_graphics, jr.sub(jr.add(l_x, jr.get_field(this, "right")), jr.get_field(this, "thickness")), jr.add(l_y, jr.get_field(this, "top")), jr.get_field(this, "thickness"), l_height])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "readOnly")) { True -> jr.not(jr.get_field(this, "checkbox")) False -> jr.JBool(False) }) { True -> case jr.truth(jr.get_field(this, "topAligned")) { True -> jr.JBool(True) False -> jr.ge(jr.get_field(this, "trackHeight"), jr.get_field(this, "size")) } False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "paintMeter_3", [l_graphics, l_x, l_y])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_radius = jr.as_i(jr.div(jr.get_field(this, "size"), jr.JInt(2)))
            let l_width = jr.as_i(case jr.truth(jr.get_field(this, "checkbox")) { True -> jr.get_field(this, "size") False -> jr.add(jr.get_field(this, "width"), jr.get_field(this, "size")) })
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(jr.get_field(this, "size"), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "pixels")), jr.mul(l_width, jr.get_field(this, "size")))) {
            True -> {
            jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_width, jr.get_field(this, "size"))]))
            Nil
        }
            False -> Nil
        }
            let l_thumb = jr.as_i(jr.add(l_radius, case jr.truth(jr.gt(jr.get_field(this, "high"), jr.get_field(this, "low"))) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.sub(jr.get_field(this, "value"), jr.get_field(this, "low"))), jr.sub(jr.get_field(this, "high"), jr.get_field(this, "low")))])) False -> jr.JInt(0) }))
            let l_ink = jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "color")))
            {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.get_field(this, "size")) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), l_width) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                let l_pixel = jr.cell(jr.as_i(jr.JInt(0)))
                case jr.truth(jr.get_field(this, "checkbox")) {
                    True -> {
                    let l_edge = case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.get(l_row), jr.JInt(2))) { True -> jr.JBool(True) False -> jr.lt(jr.get(l_column), jr.JInt(2)) }) { True -> jr.JBool(True) False -> jr.ge(jr.get(l_row), jr.sub(jr.get_field(this, "size"), jr.JInt(2))) }) { True -> jr.JBool(True) False -> jr.ge(jr.get(l_column), jr.sub(jr.get_field(this, "size"), jr.JInt(2))) }
                    let l_tick = case jr.truth(case jr.truth(jr.le(jr.call_static("Math", "abs_1", [jr.sub(jr.add(jr.get(l_row), jr.call_static("Math", "abs_1", [jr.sub(jr.get(l_column), jr.div(jr.get_field(this, "size"), jr.JInt(3)))])), jr.div(jr.mul(jr.get_field(this, "size"), jr.JInt(2)), jr.JInt(3)))]), jr.JInt(1))) { True -> jr.ge(jr.get(l_column), jr.div(jr.get_field(this, "size"), jr.JInt(6))) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_column), jr.div(jr.mul(jr.get_field(this, "size"), jr.JInt(5)), jr.JInt(6))) False -> jr.JBool(False) }
                    jr.set(l_pixel, jr.as_i(case jr.truth(case jr.truth(l_edge) { True -> jr.JBool(True) False -> case jr.truth(jr.get_field(this, "checked")) { True -> jr.not(l_tick) False -> jr.JBool(False) } }) { True -> l_ink False -> jr.JInt(jr.wrap_i(0xffffffff)) }))
                    Nil
                }
                    False -> {
                    let l_dx = jr.as_i(jr.sub(jr.get(l_column), l_thumb))
                    let l_dy = jr.as_i(jr.sub(jr.get(l_row), l_radius))
                    case jr.truth(jr.le(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)), jr.mul(l_radius, l_radius))) {
                        True -> {
                        jr.set(l_pixel, jr.as_i(l_ink))
                        Nil
                    }
                        False -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get(l_column), l_radius)) { True -> jr.lt(jr.get(l_column), jr.sub(l_width, l_radius)) False -> jr.JBool(False) }) { True -> jr.ge(jr.get(l_row), jr.sub(l_radius, jr.div(jr.get_field(this, "trackHeight"), jr.JInt(2)))) False -> jr.JBool(False) }) { True -> jr.lt(jr.get(l_row), jr.add(jr.sub(l_radius, jr.div(jr.get_field(this, "trackHeight"), jr.JInt(2))), jr.get_field(this, "trackHeight"))) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_pixel, jr.as_i(case jr.truth(jr.lt(jr.get(l_column), l_thumb)) { True -> l_ink False -> jr.JInt(jr.wrap_i(0xff9ba9b8)) }))
                        Nil
                    }
                        False -> Nil
                    }
                    }
                    Nil
                }
                }
                jr.aset(jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get(l_row), l_width), jr.get(l_column)), jr.as_i(jr.get(l_pixel)))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), l_width, case jr.truth(jr.get_field(this, "checkbox")) { True -> l_x False -> jr.sub(l_x, l_radius) }, case jr.truth(jr.get_field(this, "checkbox")) { True -> l_y False -> jr.sub(l_y, l_radius) }, l_width, jr.get_field(this, "size"), jr.JBool(True)])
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
        "GDViewControl",
        "org.allbinary.game.layer.GDViewControl",
        "Object",
        [],
        False,
        [#("width", jr.JInt(0)), #("size", jr.JInt(0)), #("color", jr.JInt(0)), #("trackHeight", jr.JInt(0)), #("low", jr.JDouble(0.0)), #("high", jr.JDouble(0.0)), #("spacing", jr.JDouble(0.0)), #("value", jr.JDouble(0.0)), #("checkbox", jr.JBool(False)), #("checked", jr.JBool(False)), #("readOnly", jr.JBool(False)), #("topAligned", jr.JBool(False)), #("border", jr.JBool(False)), #("left", jr.JInt(0)), #("top", jr.JInt(0)), #("right", jr.JInt(0)), #("bottom", jr.JInt(0)), #("outline", jr.JInt(0)), #("thickness", jr.JInt(0)), #("drawBorder", jr.JBool(False)), #("pixels", jr.JNull), #("lineColor", jr.JInt(0)), #("filledWidth", jr.JInt(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("meter_4", ["int", "int", "double", "double"], False, c1_m14__meter), 
            jr.Method("maximum_0", [], False, c1_m15__maximum), 
            jr.Method("isMeter_0", [], False, c1_m16__ismeter), 
            jr.Method("parseColor_1", ["String"], False, c1_m25__parsecolor), 
            jr.Method("slider_8", ["int", "int", "int", "int", "double", "double", "double", "double"], False, c1_m26__slider), 
            jr.Method("checkbox_3", ["int", "int", "boolean"], False, c1_m27__checkbox), 
            jr.Method("setChecked_1", ["boolean"], False, c1_m28__setchecked), 
            jr.Method("setReadOnly_1", ["boolean"], False, c1_m29__setreadonly), 
            jr.Method("checked_0", [], False, c1_m30__checked), 
            jr.Method("setValue_1", ["double"], False, c1_m31__setvalue), 
            jr.Method("setMaximum_1", ["double"], False, c1_m32__setmaximum), 
            jr.Method("value_0", [], False, c1_m33__value), 
            jr.Method("contains_2", ["int", "int"], False, c1_m34__contains), 
            jr.Method("input_2", ["int", "boolean"], False, c1_m35__input), 
            jr.Method("rectangle_5", ["int", "int", "int", "int", "int"], False, c1_m36__rectangle), 
            jr.Method("beginFrame_0", [], False, c1_m37__beginframe), 
            jr.Method("paintMeter_3", ["Graphics", "int", "int"], False, c1_m41__paintmeter), 
            jr.Method("edge_5", ["Graphics", "int", "int", "int", "int"], False, c1_m42__edge), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m43__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

