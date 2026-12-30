// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDCurvePath

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "paths", jr.new("HashMap", []))
    jr.set_field(this, "motions", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_svg] = jargs
        let l_track = jr.new("GDCurvePath$Track", [])
        jr.call(l_track, "parse_1", [l_svg])
        jr.call(jr.get_field(this, "paths"), "put_2", [l_name, l_track])
    jr.JNull
}

fn c1_m6__endpoint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_horizontal] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "paths"), "containsKey_1", [l_name]))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_track = jr.call(jr.get_field(this, "paths"), "get_1", [l_name])
            jr.ret(jr.as_d(case jr.truth(l_horizontal) { True -> jr.get_field(l_track, "x") False -> jr.get_field(l_track, "y") }))
        jr.JNull
    })
}

fn c1_m7__scale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_result = jr.new("GDCurvePath$Track", [])
        jr.for_each_simple(jr.get_field(jr.call(jr.get_field(this, "paths"), "get_1", [l_name]), "points"), fn(l_point) { {
            jr.call(l_result, "add_2", [jr.mul(l_x, jr.aget(l_point, jr.JInt(0))), jr.mul(l_y, jr.aget(l_point, jr.JInt(1)))])
            Nil
        } })
        jr.call(jr.get_field(this, "paths"), "put_2", [l_name, l_result])
    jr.JNull
}

fn c1_m8__assign(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_name, l_repeat] = jargs
        jr.call(jr.get_field(this, "motions"), "put_2", [l_owner, jr.new("GDCurvePath$Motion", [jr.call(jr.get_field(this, "paths"), "get_1", [l_name]), l_owner, l_repeat])])
    jr.JNull
}

fn c1_m9__position(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_offset] = jargs
    let l_offset = jr.as_d(l_offset)
        case jr.truth(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_owner])) {
            True -> {
            jr.set_field(jr.call(jr.get_field(this, "motions"), "get_1", [l_owner]), "offset", l_offset)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m10__accelerate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_target, l_amount] = jargs
    let l_target = jr.as_d(l_target)
    let l_amount = jr.as_d(l_amount)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_owner]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [l_owner])
            jr.set_field(l_motion, "target", l_target)
            jr.set_field(l_motion, "acceleration", jr.call_static("Math", "abs_1", [l_amount]))
        jr.JNull
    })
}

fn c1_m11__speed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
    jr.as_d(case jr.truth(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_owner])) { True -> jr.get_field(jr.call(jr.get_field(this, "motions"), "get_1", [l_owner]), "speed") False -> jr.JInt(0) })
}

fn c1_m12__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner] = jargs
    jr.as_d(case jr.truth(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_owner])) { True -> jr.get_field(jr.call(jr.get_field(this, "motions"), "get_1", [l_owner]), "angle") False -> jr.JInt(0) })
}

fn c1_m13__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_delta] = jargs
    let l_delta = jr.as_j(l_delta)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [l_layer])
            let l_change = jr.as_d(jr.div(jr.mul(jr.get_field(l_motion, "acceleration"), l_delta), jr.JDouble(1000.0)))
            jr.compound(fn() { jr.get_field(l_motion, "speed") }, fn(jv) { jr.add(jv, jr.call_static("Math", "max_2", [jr.neg(l_change), jr.call_static("Math", "min_2", [l_change, jr.sub(jr.get_field(l_motion, "target"), jr.get_field(l_motion, "speed"))])])) }, fn(jv) { jr.set_field(l_motion, "speed", jv) })
            let l_track = jr.get_field(l_motion, "track")
            jr.compound(fn() { jr.get_field(l_motion, "offset") }, fn(jv) { jr.add(jv, jr.div(jr.mul(jr.get_field(l_motion, "speed"), l_delta), jr.JDouble(1000.0))) }, fn(jv) { jr.set_field(l_motion, "offset", jv) })
            case jr.truth(jr.get_field(l_motion, "repeat")) {
            True -> {
            jr.compound(fn() { jr.get_field(l_motion, "offset") }, fn(jv) { jr.sub(jv, jr.mul(jr.call_static("Math", "floor_1", [jr.div(jr.get_field(l_motion, "offset"), jr.alen(l_track))]), jr.to_d(jr.alen(l_track)))) }, fn(jv) { jr.set_field(l_motion, "offset", jv) })
            Nil
        }
            False -> {
            jr.set_field(l_motion, "offset", jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.alen(l_track), jr.get_field(l_motion, "offset")])]))
            Nil
        }
        }
            let l_high = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(l_track, "points"), "size_0", []), jr.JInt(1))))
            let l_low = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.gt(jr.sub(jr.get(l_high), jr.get(l_low)), jr.JInt(1)) }, fn() {
            let l_middle = jr.as_i(jr.div(jr.add(jr.get(l_high), jr.get(l_low)), jr.JInt(2)))
            case jr.truth(jr.lt(jr.aget(jr.call(jr.get_field(l_track, "points"), "get_1", [l_middle]), jr.JInt(2)), jr.get_field(l_motion, "offset"))) {
                True -> {
                jr.set(l_low, jr.as_i(l_middle))
                Nil
            }
                False -> {
                jr.set(l_high, jr.as_i(l_middle))
                Nil
            }
            }
            Nil
        })
            let l_a = jr.call(jr.get_field(l_track, "points"), "get_1", [jr.get(l_low)])
            let l_b = jr.call(jr.get_field(l_track, "points"), "get_1", [jr.get(l_high)])
            let l_t = jr.as_d(jr.div(jr.sub(jr.get_field(l_motion, "offset"), jr.aget(l_a, jr.JInt(2))), jr.call_static("Math", "max_2", [jr.JDouble(0.000001), jr.sub(jr.aget(l_b, jr.JInt(2)), jr.aget(l_a, jr.JInt(2)))])))
            jr.set_field(l_motion, "angle", jr.add(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(jr.aget(l_b, jr.JInt(1)), jr.aget(l_a, jr.JInt(1))), jr.sub(jr.aget(l_b, jr.JInt(0)), jr.aget(l_a, jr.JInt(0)))])]), jr.to_d(case jr.truth(jr.lt(jr.get_field(l_motion, "speed"), jr.JInt(0))) { True -> jr.JInt(180) False -> jr.JInt(0) })))
            case jr.truth(jr.lt(jr.get_field(l_motion, "angle"), jr.JInt(0))) {
            True -> {
            jr.compound(fn() { jr.get_field(l_motion, "angle") }, fn(jv) { jr.add(jv, jr.JInt(360)) }, fn(jv) { jr.set_field(l_motion, "angle", jv) })
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(l_layer, "gdObject"), "setX_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.add(jr.get_field(l_motion, "x"), jr.aget(l_a, jr.JInt(0))), jr.mul(jr.sub(jr.aget(l_b, jr.JInt(0)), jr.aget(l_a, jr.JInt(0))), l_t))]))])
            jr.call(jr.get_field(l_layer, "gdObject"), "setY_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.add(jr.get_field(l_motion, "y"), jr.aget(l_a, jr.JInt(1))), jr.mul(jr.sub(jr.aget(l_b, jr.JInt(1)), jr.aget(l_a, jr.JInt(1))), l_t))]))])
            jr.call(l_layer, "updatePosition_0", [])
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
        "GDCurvePath",
        "org.allbinary.game.canvas.GDCurvePath",
        "Object",
        [],
        False,
        [#("paths", jr.JNull), #("motions", jr.JNull)],
        [],
        [
            jr.Method("create_2", ["String", "String"], False, c1_m5__create), 
            jr.Method("endpoint_2", ["String", "boolean"], False, c1_m6__endpoint), 
            jr.Method("scale_3", ["String", "double", "double"], False, c1_m7__scale), 
            jr.Method("assign_3", ["GDGameLayer", "String", "boolean"], False, c1_m8__assign), 
            jr.Method("position_2", ["GDGameLayer", "double"], False, c1_m9__position), 
            jr.Method("accelerate_3", ["GDGameLayer", "double", "double"], False, c1_m10__accelerate), 
            jr.Method("speed_1", ["GDGameLayer"], False, c1_m11__speed), 
            jr.Method("angle_1", ["GDGameLayer"], False, c1_m12__angle), 
            jr.Method("step_2", ["GDGameLayer", "long"], False, c1_m13__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDCurvePath$Track

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "points", jr.new("ArrayList", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m7__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
            case jr.truth(jr.not(jr.call(jr.get_field(this, "points"), "isEmpty_0", []))) {
                True -> {
                jr.set_field(this, "length", jr.as_i(jr.to_i(jr.add(jr.get_field(this, "length"), jr.call_static("Math", "hypot_2", [jr.sub(l_x, jr.get_field(this, "x")), jr.sub(l_y, jr.get_field(this, "y"))])))))
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "x", jr.as_d(l_x))
            jr.set_field(this, "y", jr.as_d(l_y))
            jr.call(jr.get_field(this, "points"), "add_1", [jr.array_of("D", [l_x, l_y, jr.to_d(jr.get_field(this, "length"))])])
    jr.JNull
}

fn c2_m8__cubic(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b, l_c, l_d, l_e, l_f] = jargs
    let l_a = jr.as_d(l_a)
    let l_b = jr.as_d(l_b)
    let l_c = jr.as_d(l_c)
    let l_d = jr.as_d(l_d)
    let l_e = jr.as_d(l_e)
    let l_f = jr.as_d(l_f)
            let l_start_x = jr.as_d(jr.get_field(this, "x"))
            let l_start_y = jr.as_d(jr.get_field(this, "y"))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(1)))
                jr.for_simple(fn() { jr.le(jr.get(l_i), jr.JInt(48)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_t = jr.as_d(jr.div(jr.to_d(jr.get(l_i)), jr.JDouble(48.0)))
                let l_u = jr.as_d(jr.sub(jr.JDouble(1.0), l_t))
                jr.call(this, "add_2", [jr.add(jr.add(jr.add(jr.mul(jr.mul(jr.mul(l_u, l_u), l_u), l_start_x), jr.mul(jr.mul(jr.mul(jr.mul(jr.JDouble(3.0), l_u), l_u), l_t), l_a)), jr.mul(jr.mul(jr.mul(jr.mul(jr.JDouble(3.0), l_u), l_t), l_t), l_c)), jr.mul(jr.mul(jr.mul(l_t, l_t), l_t), l_e)), jr.add(jr.add(jr.add(jr.mul(jr.mul(jr.mul(l_u, l_u), l_u), l_start_y), jr.mul(jr.mul(jr.mul(jr.mul(jr.JDouble(3.0), l_u), l_u), l_t), l_b)), jr.mul(jr.mul(jr.mul(jr.mul(jr.JDouble(3.0), l_u), l_t), l_t), l_d)), jr.mul(jr.mul(jr.mul(l_t, l_t), l_t), l_f))])
                Nil
            })
                Nil
            }
            jr.set_field(this, "cx", jr.as_d(l_c))
            jr.set_field(this, "cy", jr.as_d(l_d))
    jr.JNull
}

fn c2_m9__parse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_svg] = jargs
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            let l_mode = jr.cell(jr.as_c(jr.JChar(77)))
            let l_values = jr.new_array("D", 1, [jr.JInt(6)])
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_loop("", fn() { jr.lt(jr.get(l_index), jr.call(l_svg, "length_0", [])) }, fn() {
                let l_first = jr.as_c(jr.call(l_svg, "charAt_1", [jr.get(l_index)]))
                case jr.truth(case jr.truth(jr.call_static("Character", "isWhitespace_1", [l_first])) { True -> jr.JBool(True) False -> jr.eq(l_first, jr.JChar(44)) }) {
                    True -> {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call_static("Character", "isLetter_1", [l_first])) {
                    True -> {
                    jr.set(l_mode, jr.as_c(l_first))
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    case jr.truth(case jr.truth(jr.eq(jr.get(l_mode), jr.JChar(122))) { True -> jr.JBool(True) False -> jr.eq(jr.get(l_mode), jr.JChar(90)) }) {
                        True -> {
                        jr.call(this, "add_2", [jr.aget(jr.call(jr.get_field(this, "points"), "get_1", [jr.JInt(0)]), jr.JInt(0)), jr.aget(jr.call(jr.get_field(this, "points"), "get_1", [jr.JInt(0)]), jr.JInt(1))])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_start = jr.as_i(jr.get(l_index))
                case jr.truth(case jr.truth(jr.eq(l_first, jr.JChar(45))) { True -> jr.JBool(True) False -> jr.eq(l_first, jr.JChar(43)) }) {
                    True -> {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    Nil
                }
                    False -> Nil
                }
                jr.while_simple(fn() { case jr.truth(jr.lt(jr.get(l_index), jr.call(l_svg, "length_0", []))) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_svg, "charAt_1", [jr.get(l_index)])]) False -> jr.JBool(False) } }, fn() {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    Nil
                })
                case jr.truth(case jr.truth(jr.lt(jr.get(l_index), jr.call(l_svg, "length_0", []))) { True -> jr.eq(jr.call(l_svg, "charAt_1", [jr.get(l_index)]), jr.JChar(46)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                    jr.while_simple(fn() { case jr.truth(jr.lt(jr.get(l_index), jr.call(l_svg, "length_0", []))) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_svg, "charAt_1", [jr.get(l_index)])]) False -> jr.JBool(False) } }, fn() {
                        jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True)
                        Nil
                    })
                    Nil
                }
                    False -> Nil
                }
                let l_base = jr.as_d(case jr.truth(jr.call_static("Character", "isLowerCase_1", [jr.get(l_mode)])) { True -> case jr.truth(jr.eq(jr.rem(jr.get(l_count), jr.JInt(2)), jr.JInt(0))) { True -> jr.get_field(this, "x") False -> jr.get_field(this, "y") } False -> jr.JInt(0) })
                jr.aset(l_values, jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True), jr.as_d(jr.add(l_base, jr.call_static("Double", "parseDouble_1", [jr.call(l_svg, "substring_2", [l_start, jr.get(l_index)])]))))
                {
                jr.switch(jr.call_static("Character", "toUpperCase_1", [jr.get(l_mode)]), [
                #(False, [jr.JChar(77)], fn() {
                    Nil
                }),
                #(False, [jr.JChar(76)], fn() {
                        case jr.truth(jr.eq(jr.get(l_count), jr.JInt(2))) {
                            True -> {
                            jr.call(this, "add_2", [jr.aget(l_values, jr.JInt(0)), jr.aget(l_values, jr.JInt(1))])
                            jr.set(l_count, jr.as_i(jr.JInt(0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JChar(67)], fn() {
                        case jr.truth(jr.eq(jr.get(l_count), jr.JInt(6))) {
                            True -> {
                            jr.call(this, "cubic_6", [jr.aget(l_values, jr.JInt(0)), jr.aget(l_values, jr.JInt(1)), jr.aget(l_values, jr.JInt(2)), jr.aget(l_values, jr.JInt(3)), jr.aget(l_values, jr.JInt(4)), jr.aget(l_values, jr.JInt(5))])
                            jr.set(l_count, jr.as_i(jr.JInt(0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JChar(83)], fn() {
                        case jr.truth(jr.eq(jr.get(l_count), jr.JInt(4))) {
                            True -> {
                            jr.call(this, "cubic_6", [jr.sub(jr.mul(jr.JDouble(2.0), jr.get_field(this, "x")), jr.get_field(this, "cx")), jr.sub(jr.mul(jr.JDouble(2.0), jr.get_field(this, "y")), jr.get_field(this, "cy")), jr.aget(l_values, jr.JInt(0)), jr.aget(l_values, jr.JInt(1)), jr.aget(l_values, jr.JInt(2)), jr.aget(l_values, jr.JInt(3))])
                            jr.set(l_count, jr.as_i(jr.JInt(0)))
                            Nil
                        }
                            False -> Nil
                        }
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unsupported SVG command "), jr.get(l_mode))]))
                    Nil
                })])
                Nil
                }
                Nil
            })
            case jr.truth(case jr.truth(jr.ne(jr.get(l_count), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "length"), jr.JInt(0)) }) {
                True -> {
                jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Incomplete SVG path")]))
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDCurvePath$Track",
        "org.allbinary.game.canvas.GDCurvePath$Track",
        "Object",
        [],
        False,
        [#("points", jr.JNull), #("length", jr.JDouble(0.0)), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("cx", jr.JDouble(0.0)), #("cy", jr.JDouble(0.0))],
        [],
        [
            jr.Method("add_2", ["double", "double"], False, c2_m7__add), 
            jr.Method("cubic_6", ["double", "double", "double", "double", "double", "double"], False, c2_m8__cubic), 
            jr.Method("parse_1", ["String"], False, c2_m9__parse), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDCurvePath$Motion

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_track, l_layer, l_repeat] = jargs
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "track", l_track)
            jr.set_field(this, "x", jr.as_d(jr.sub(jr.call(l_layer, "getXP_0", []), jr.aget(jr.call(jr.get_field(l_track, "points"), "get_1", [jr.JInt(0)]), jr.JInt(0)))))
            jr.set_field(this, "y", jr.as_d(jr.sub(jr.call(l_layer, "getYP_0", []), jr.aget(jr.call(jr.get_field(l_track, "points"), "get_1", [jr.JInt(0)]), jr.JInt(1)))))
            jr.set_field(this, "repeat", l_repeat)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDCurvePath$Motion",
        "org.allbinary.game.canvas.GDCurvePath$Motion",
        "Object",
        [],
        False,
        [#("track", jr.JNull), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("repeat", jr.JBool(False)), #("speed", jr.JDouble(0.0)), #("target", jr.JDouble(0.0)), #("acceleration", jr.JDouble(0.0)), #("offset", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_3", ["GDCurvePath$Track", "GDGameLayer", "boolean"], False, c3_jinit10)],
        c3_jfields,
        c3_jclinit,
    )
}

