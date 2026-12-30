// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTurret

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m15__degrees(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.as_d(jr.sub(l_value, jr.mul(jr.JDouble(360.0), jr.call_static("Math", "floor_1", [jr.div(l_value, jr.JDouble(360.0))]))))
}

fn c1_m16__limit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "minimum"), jr.get_field(this, "maximum"))) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("GDTurret", "degrees_1", [l_value])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.get_field(this, "minimum"), jr.get_field(this, "maximum"))) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Math", "max_2", [jr.get_field(this, "minimum"), jr.call_static("Math", "min_2", [jr.get_field(this, "maximum"), l_value])])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(l_value))
        jr.JNull
    })
}

fn c1_m17__target(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_direction = jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.sub(l_y, jr.to_d(jr.call(l_any_type, "Y_0", []))), jr.sub(l_x, jr.to_d(jr.call(l_any_type, "X_0", [])))])]))
    jr.as_d(jr.add(jr.get_field(this, "origin"), jr.call_static("GDTurret", "degrees_1", [jr.sub(l_direction, jr.get_field(this, "origin"))])))
}

fn c1_m18__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "angle"))
}

fn c1_m19__moving(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "moved")
}

fn c1_m20__moveclockwise(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "clockwise", jr.JBool(True))
    jr.JNull
}

fn c1_m21__movecounterclockwise(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "counterClockwise", jr.JBool(True))
    jr.JNull
}

fn c1_m22__movetoward(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_any_type, l_x, l_y, l_margin] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_margin = jr.as_d(l_margin)
        let l_target = jr.as_d(jr.call(this, "target_3", [l_any_type, l_x, l_y]))
        case jr.truth(jr.lt(jr.get_field(this, "minimum"), jr.get_field(this, "maximum"))) {
            True -> {
            case jr.truth(jr.gt(jr.get_field(this, "angle"), jr.add(l_target, l_margin))) {
                True -> {
                jr.call(this, "moveCounterClockwise_0", [])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.lt(jr.get_field(this, "angle"), jr.sub(l_target, l_margin))) {
                True -> {
                jr.call(this, "moveClockwise_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(this, "minimum"), jr.get_field(this, "maximum"))) {
            True -> {
            case jr.truth(jr.lt(jr.call_static("GDTurret", "degrees_1", [jr.sub(jr.add(jr.JDouble(180.0), l_target), jr.get_field(this, "angle"))]), jr.sub(jr.JDouble(180.0), l_margin))) {
                True -> {
                jr.call(this, "moveCounterClockwise_0", [])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.lt(jr.call_static("GDTurret", "degrees_1", [jr.sub(jr.add(jr.JDouble(180.0), jr.get_field(this, "angle")), l_target)]), jr.sub(jr.JDouble(180.0), l_margin))) {
                True -> {
                jr.call(this, "moveClockwise_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m23__aimtoward(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        jr.call(this, "aim_2", [l_layer, jr.call(this, "target_3", [jr.get_field(l_layer, "gdObject"), l_x, l_y])])
    jr.JNull
}

fn c1_m24__aim(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_value] = jargs
    let l_value = jr.as_d(l_value)
        jr.set_field(this, "angle", jr.as_d(jr.call(this, "limit_1", [l_value])))
        case jr.truth(jr.get_field(this, "rotate")) {
            True -> {
            jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.get_field(this, "angle")), l_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m25__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_elapsed_millis] = jargs
    let l_elapsed_millis = jr.as_j(l_elapsed_millis)
        let l_seconds = jr.as_d(jr.div(jr.to_d(l_elapsed_millis), jr.JDouble(1000.0)))
        case jr.truth(jr.eq(jr.get_field(this, "clockwise"), jr.get_field(this, "counterClockwise"))) {
            True -> {
            case jr.truth(jr.gt(jr.get_field(this, "speed"), jr.JDouble(0.0))) {
                True -> {
                jr.set_field(this, "speed", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(this, "speed"), jr.mul(jr.get_field(this, "deceleration"), l_seconds))])))
                Nil
            }
                False -> case jr.truth(jr.lt(jr.get_field(this, "speed"), jr.JDouble(0.0))) {
                True -> {
                jr.set_field(this, "speed", jr.as_d(jr.call_static("Math", "min_2", [jr.JInt(0), jr.add(jr.get_field(this, "speed"), jr.mul(jr.get_field(this, "deceleration"), l_seconds))])))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> {
            jr.compound(fn() { jr.get_field(this, "speed") }, fn(jv) { jr.add(jv, jr.mul(case jr.truth(jr.get_field(this, "clockwise")) { True -> jr.get_field(this, "acceleration") False -> jr.neg(jr.get_field(this, "acceleration")) }, l_seconds)) }, fn(jv) { jr.set_field(this, "speed", jv) })
            jr.set_field(this, "speed", jr.as_d(jr.call_static("Math", "max_2", [jr.neg(jr.get_field(this, "speedMax")), jr.call_static("Math", "min_2", [jr.get_field(this, "speedMax"), jr.get_field(this, "speed")])])))
            Nil
        }
        }
        jr.call(this, "aim_2", [l_layer, jr.add(jr.get_field(this, "angle"), jr.mul(jr.get_field(this, "speed"), l_seconds))])
        jr.set_field(this, "moved", jr.ne(jr.get_field(this, "speed"), jr.JDouble(0.0)))
        jr.set_field(this, "clockwise", jr.JBool(False))
        jr.set_field(this, "counterClockwise", jr.JBool(False))
    jr.JNull
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_minimum, l_maximum, l_speed_max, l_acceleration, l_deceleration, l_rotate] = jargs
    let l_minimum = jr.as_d(l_minimum)
    let l_maximum = jr.as_d(l_maximum)
    let l_speed_max = jr.as_d(l_speed_max)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_deceleration = jr.as_d(l_deceleration)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "name", l_name)
        jr.set_field(this, "minimum", jr.as_d(l_minimum))
        jr.set_field(this, "maximum", jr.as_d(l_maximum))
        jr.set_field(this, "speedMax", jr.as_d(l_speed_max))
        jr.set_field(this, "acceleration", jr.as_d(l_acceleration))
        jr.set_field(this, "deceleration", jr.as_d(l_deceleration))
        jr.set_field(this, "rotate", l_rotate)
        jr.set_field(this, "angle", jr.as_d(jr.call(this, "limit_1", [jr.div(jr.add(l_minimum, l_maximum), jr.JDouble(2.0))])))
        jr.set_field(this, "origin", jr.as_d(jr.sub(jr.div(jr.add(l_minimum, l_maximum), jr.JDouble(2.0)), jr.JDouble(180.0))))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTurret",
        "org.allbinary.game.layout.GDTurret",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("minimum", jr.JDouble(0.0)), #("maximum", jr.JDouble(0.0)), #("speedMax", jr.JDouble(0.0)), #("acceleration", jr.JDouble(0.0)), #("deceleration", jr.JDouble(0.0)), #("rotate", jr.JBool(False)), #("origin", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("speed", jr.JDouble(0.0)), #("clockwise", jr.JBool(False)), #("counterClockwise", jr.JBool(False)), #("moved", jr.JBool(False))],
        [],
        [
            jr.Method("degrees_1", ["double"], True, c1_m15__degrees), 
            jr.Method("limit_1", ["double"], False, c1_m16__limit), 
            jr.Method("target_3", ["GDObject", "double", "double"], False, c1_m17__target), 
            jr.Method("angle_0", [], False, c1_m18__angle), 
            jr.Method("moving_0", [], False, c1_m19__moving), 
            jr.Method("moveClockwise_0", [], False, c1_m20__moveclockwise), 
            jr.Method("moveCounterClockwise_0", [], False, c1_m21__movecounterclockwise), 
            jr.Method("moveToward_4", ["GDObject", "double", "double", "double"], False, c1_m22__movetoward), 
            jr.Method("aimToward_3", ["GDGameLayer", "double", "double"], False, c1_m23__aimtoward), 
            jr.Method("aim_2", ["GDGameLayer", "double"], False, c1_m24__aim), 
            jr.Method("step_2", ["GDGameLayer", "long"], False, c1_m25__step), 
            jr.Method("jinit_7", ["String", "double", "double", "double", "double", "double", "boolean"], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

