// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDEventForces

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "motions", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__setvelocity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
        let l_motion = jr.new("GDEventForces$Motion", [])
        jr.set_field(l_motion, "vx", l_x)
        jr.set_field(l_motion, "vy", l_y)
        jr.call(jr.get_field(this, "motions"), "put_2", [jr.get_field(l_layer, "gdObject"), l_motion])
    jr.JNull
}

fn c1_m4__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_degrees, l_speed] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_speed = jr.as_d(l_speed)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "motions"), "put_2", [jr.get_field(l_layer, "gdObject"), jr.new("GDEventForces$Motion", [])])
            Nil
        }
            False -> Nil
        }
        let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
        jr.compound(fn() { jr.get_field(l_motion, "vx") }, fn(jv) { jr.add(jv, jr.mul(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]), l_speed)) }, fn(jv) { jr.set_field(l_motion, "vx", jv) })
        jr.compound(fn() { jr.get_field(l_motion, "vy") }, fn(jv) { jr.add(jv, jr.mul(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]), l_speed)) }, fn(jv) { jr.set_field(l_motion, "vy", jv) })
    jr.JNull
}

fn c1_m5__speed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            jr.ret(jr.as_d(jr.call_static("Math", "hypot_2", [jr.get_field(l_motion, "vx"), jr.get_field(l_motion, "vy")])))
        jr.JNull
    })
}

fn c1_m6__angle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "ForceAngle_0", []))))
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            jr.ret(jr.as_d(jr.rem(jr.add(jr.JDouble(360.0), jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get_field(l_motion, "vy"), jr.get_field(l_motion, "vx")])])), jr.JDouble(360.0))))
        jr.JNull
    })
}

fn c1_m7__reflectnormal(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_nx, l_ny] = jargs
    let l_nx = jr.as_d(l_nx)
    let l_ny = jr.as_d(l_ny)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            let l_dot = jr.as_d(jr.add(jr.mul(jr.get_field(l_motion, "vx"), l_nx), jr.mul(jr.get_field(l_motion, "vy"), l_ny)))
            case jr.truth(jr.ge(l_dot, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(l_motion, "vx") }, fn(jv) { jr.sub(jv, jr.mul(jr.mul(jr.JDouble(2.0), l_dot), l_nx)) }, fn(jv) { jr.set_field(l_motion, "vx", jv) })
            jr.compound(fn() { jr.get_field(l_motion, "vy") }, fn(jv) { jr.sub(jv, jr.mul(jr.mul(jr.JDouble(2.0), l_dot), l_ny)) }, fn(jv) { jr.set_field(l_motion, "vy", jv) })
            jr.set_field(l_motion, "xFraction", jr.JInt(0))
            jr.set_field(l_motion, "yFraction", jr.JInt(0))
        jr.JNull
    })
}

fn c1_m8__reflect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal, l_sign] = jargs
    let l_sign = jr.as_i(l_sign)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            case jr.truth(l_horizontal) {
            True -> {
            jr.set_field(l_motion, "vx", jr.mul(l_sign, jr.call_static("Math", "abs_1", [jr.get_field(l_motion, "vx")])))
            jr.set_field(l_motion, "xFraction", jr.JInt(0))
            Nil
        }
            False -> {
            jr.set_field(l_motion, "vy", jr.mul(l_sign, jr.call_static("Math", "abs_1", [jr.get_field(l_motion, "vy")])))
            jr.set_field(l_motion, "yFraction", jr.JInt(0))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m9__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(this, "motions"), "remove_1", [jr.get_field(l_layer, "gdObject")])
        jr.call(l_layer, "StopForce_0", [])
    jr.JNull
}

fn c1_m10__impulse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_degrees, l_speed, l_elapsed] = jargs
    let l_degrees = jr.as_d(l_degrees)
    let l_speed = jr.as_d(l_speed)
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_elapsed, jr.JLong(0))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "motions"), "put_2", [jr.get_field(l_layer, "gdObject"), jr.new("GDEventForces$Motion", [])])
            Nil
        }
            False -> Nil
        }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            let l_distance = jr.as_d(jr.div(jr.mul(l_speed, jr.to_d(l_elapsed)), jr.JDouble(1000.0)))
            jr.call(this, "advance_5", [l_layer, l_motion, jr.mul(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]), l_distance), jr.mul(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_degrees])]), l_distance), l_elapsed])
        jr.JNull
    })
}

fn c1_m11__component(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_horizontal, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            case jr.truth(jr.eq(l_motion, jr.JNull)) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_base = jr.as_d(case jr.truth(l_horizontal) { True -> jr.get_field(l_motion, "vx") False -> jr.get_field(l_motion, "vy") })
            case jr.truth(jr.ne(jr.get_field(l_motion, "impulseFrame"), l_frame)) {
            True -> {
            jr.ret(jr.as_d(l_base))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.add(l_base, case jr.truth(l_horizontal) { True -> jr.get_field(l_motion, "frameX") False -> jr.get_field(l_motion, "frameY") })))
        jr.JNull
    })
}

fn c1_m12__impulsexy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_vx, l_vy, l_elapsed] = jargs
    let l_vx = jr.as_d(l_vx)
    let l_vy = jr.as_d(l_vy)
    let l_elapsed = jr.as_j(l_elapsed)
        jr.call(this, "moveBy_4", [l_layer, jr.div(jr.mul(l_vx, jr.to_d(l_elapsed)), jr.JDouble(1000.0)), jr.div(jr.mul(l_vy, jr.to_d(l_elapsed)), jr.JDouble(1000.0)), l_elapsed])
    jr.JNull
}

fn c1_m13__impulsexy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_vx, l_vy, l_elapsed, l_frame] = jargs
    let l_vx = jr.as_d(l_vx)
    let l_vy = jr.as_d(l_vy)
    let l_elapsed = jr.as_j(l_elapsed)
    let l_frame = jr.as_j(l_frame)
        jr.call(this, "impulseXY_4", [l_layer, l_vx, l_vy, l_elapsed])
        let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
        case jr.truth(jr.ne(jr.get_field(l_motion, "impulseFrame"), l_frame)) {
            True -> {
            jr.set_field(l_motion, "frameX", jr.JInt(0))
            jr.set_field(l_motion, "frameY", jr.JInt(0))
            jr.set_field(l_motion, "impulseFrame", l_frame)
            Nil
        }
            False -> Nil
        }
        jr.compound(fn() { jr.get_field(l_motion, "frameX") }, fn(jv) { jr.add(jv, l_vx) }, fn(jv) { jr.set_field(l_motion, "frameX", jv) })
        jr.compound(fn() { jr.get_field(l_motion, "frameY") }, fn(jv) { jr.add(jv, l_vy) }, fn(jv) { jr.set_field(l_motion, "frameY", jv) })
    jr.JNull
}

fn c1_m14__moveby(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_dx, l_dy, l_elapsed] = jargs
    let l_dx = jr.as_d(l_dx)
    let l_dy = jr.as_d(l_dy)
    let l_elapsed = jr.as_j(l_elapsed)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "motions"), "put_2", [jr.get_field(l_layer, "gdObject"), jr.new("GDEventForces$Motion", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(this, "advance_5", [l_layer, jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")]), l_dx, l_dy, l_elapsed])
    jr.JNull
}

fn c1_m15__rotate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_degrees] = jargs
    let l_degrees = jr.as_d(l_degrees)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) {
            True -> {
            jr.call(jr.get_field(this, "motions"), "put_2", [jr.get_field(l_layer, "gdObject"), jr.new("GDEventForces$Motion", [])])
            Nil
        }
            False -> Nil
        }
        let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
        jr.compound(fn() { jr.get_field(l_motion, "angleFraction") }, fn(jv) { jr.add(jv, l_degrees) }, fn(jv) { jr.set_field(l_motion, "angleFraction", jv) })
        let l_turn = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_motion, "angleFraction")])))
        jr.compound(fn() { jr.get_field(l_motion, "angleFraction") }, fn(jv) { jr.sub(jv, l_turn) }, fn(jv) { jr.set_field(l_motion, "angleFraction", jv) })
        case jr.truth(jr.ne(l_turn, jr.JInt(0))) {
            True -> {
            jr.call(jr.get_field(l_layer, "gdObject"), "setAngle_2", [jr.to_s(jr.add(jr.to_i(jr.call(jr.get_field(l_layer, "gdObject"), "Angle_0", [])), l_turn)), l_layer])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_motion, l_x, l_y, l_elapsed] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    let l_elapsed = jr.as_j(l_elapsed)
        jr.compound(fn() { jr.get_field(l_motion, "xFraction") }, fn(jv) { jr.add(jv, l_x) }, fn(jv) { jr.set_field(l_motion, "xFraction", jv) })
        jr.compound(fn() { jr.get_field(l_motion, "yFraction") }, fn(jv) { jr.add(jv, l_y) }, fn(jv) { jr.set_field(l_motion, "yFraction", jv) })
        let l_dx = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_motion, "xFraction")])))
        let l_dy = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_motion, "yFraction")])))
        jr.compound(fn() { jr.get_field(l_motion, "xFraction") }, fn(jv) { jr.sub(jv, l_dx) }, fn(jv) { jr.set_field(l_motion, "xFraction", jv) })
        jr.compound(fn() { jr.get_field(l_motion, "yFraction") }, fn(jv) { jr.sub(jv, l_dy) }, fn(jv) { jr.set_field(l_motion, "yFraction", jv) })
        jr.call(l_layer, "setPosition_3", [jr.add(jr.call(l_layer, "getXP_0", []), l_dx), jr.add(jr.call(l_layer, "getYP_0", []), l_dy), jr.call(l_layer, "getZP_0", [])])
        jr.call(l_layer, "updateGDObject_1", [l_elapsed])
    jr.JNull
}

fn c1_m17__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(jr.le(l_elapsed, jr.JLong(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.not(jr.call(jr.get_field(this, "motions"), "containsKey_1", [jr.get_field(l_layer, "gdObject")]))) { True -> jr.JBool(True) False -> jr.call(l_layer, "isDestroyed_0", []) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_motion = jr.call(jr.get_field(this, "motions"), "get_1", [jr.get_field(l_layer, "gdObject")])
            jr.call(this, "advance_5", [l_layer, l_motion, jr.div(jr.mul(jr.get_field(l_motion, "vx"), l_elapsed), jr.JDouble(1000.0)), jr.div(jr.mul(jr.get_field(l_motion, "vy"), l_elapsed), jr.JDouble(1000.0)), l_elapsed])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m18__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "motions"), "clear_0", [])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDEventForces",
        "org.allbinary.game.canvas.GDEventForces",
        "Object",
        [],
        False,
        [#("motions", jr.JNull)],
        [],
        [
            jr.Method("setVelocity_3", ["GDGameLayer", "double", "double"], False, c1_m3__setvelocity), 
            jr.Method("add_3", ["GDGameLayer", "double", "double"], False, c1_m4__add), 
            jr.Method("speed_1", ["GDGameLayer"], False, c1_m5__speed), 
            jr.Method("angle_1", ["GDGameLayer"], False, c1_m6__angle), 
            jr.Method("reflectNormal_3", ["GDGameLayer", "double", "double"], False, c1_m7__reflectnormal), 
            jr.Method("reflect_3", ["GDGameLayer", "boolean", "int"], False, c1_m8__reflect), 
            jr.Method("stop_1", ["GDGameLayer"], False, c1_m9__stop), 
            jr.Method("impulse_4", ["GDGameLayer", "double", "double", "long"], False, c1_m10__impulse), 
            jr.Method("component_3", ["GDGameLayer", "boolean", "long"], False, c1_m11__component), 
            jr.Method("impulseXY_4", ["GDGameLayer", "double", "double", "long"], False, c1_m12__impulsexy), 
            jr.Method("impulseXY_5", ["GDGameLayer", "double", "double", "long", "long"], False, c1_m13__impulsexy), 
            jr.Method("moveBy_4", ["GDGameLayer", "double", "double", "long"], False, c1_m14__moveby), 
            jr.Method("rotate_2", ["GDGameLayer", "double"], False, c1_m15__rotate), 
            jr.Method("advance_5", ["GDGameLayer", "GDEventForces$Motion", "double", "double", "long"], False, c1_m16__advance), 
            jr.Method("step_2", ["BasicArrayList", "long"], False, c1_m17__step), 
            jr.Method("reset_0", [], False, c1_m18__reset), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDEventForces$Motion

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "impulseFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDEventForces$Motion",
        "org.allbinary.game.canvas.GDEventForces$Motion",
        "Object",
        [],
        False,
        [#("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("xFraction", jr.JDouble(0.0)), #("yFraction", jr.JDouble(0.0)), #("angleFraction", jr.JDouble(0.0)), #("impulseFrame", jr.JLong(0)), #("frameX", jr.JDouble(0.0)), #("frameY", jr.JDouble(0.0))],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

