// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDHedgehogMotion

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "bodies", jr.new("IdentityHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__body(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "bodies"), "containsKey_1", [l_layer]))) {
            True -> {
            jr.call(jr.get_field(this, "bodies"), "put_2", [l_layer, jr.new("GDHedgehogMotion$Body", [l_layer])])
            Nil
        }
            False -> Nil
        }
    jr.call(jr.get_field(this, "bodies"), "get_1", [l_layer])
}

fn c1_m5__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "bodies"), "clear_0", [])
    jr.JNull
}

fn c1_m6__control(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_control] = jargs
        let l_body = jr.call(this, "body_1", [l_layer])
        case jr.truth(jr.call(jr.JStr("Left"), "equals_1", [l_control])) {
            True -> {
            jr.set_field(l_body, "left", jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("Right"), "equals_1", [l_control])) {
            True -> {
            jr.set_field(l_body, "right", jr.JBool(True))
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("Jump"), "equals_1", [l_control])) {
            True -> {
            jr.set_field(l_body, "jump", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        }
        }
    jr.JNull
}

fn c1_m7__approach(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value, l_target, l_change] = jargs
    let l_value = jr.as_d(l_value)
    let l_target = jr.as_d(l_target)
    let l_change = jr.as_d(l_change)
    jr.as_d(case jr.truth(jr.lt(l_value, l_target)) { True -> jr.call_static("Math", "min_2", [l_target, jr.add(l_value, l_change)]) False -> jr.call_static("Math", "max_2", [l_target, jr.sub(l_value, l_change)]) })
}

fn c1_m8__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_profile, l_milliseconds, l_name, l_controls, l_gravity, l_jump, l_max_speed, l_fall_limit, l_acceleration, l_air_acceleration, l_friction, l_braking, l_jump_reducer, l_origin_to_foot, l_sensor] = jargs
    let l_milliseconds = jr.as_j(l_milliseconds)
    let l_gravity = jr.as_d(l_gravity)
    let l_jump = jr.as_d(l_jump)
    let l_max_speed = jr.as_d(l_max_speed)
    let l_fall_limit = jr.as_d(l_fall_limit)
    let l_acceleration = jr.as_d(l_acceleration)
    let l_air_acceleration = jr.as_d(l_air_acceleration)
    let l_friction = jr.as_d(l_friction)
    let l_braking = jr.as_d(l_braking)
    let l_jump_reducer = jr.as_d(l_jump_reducer)
    let l_origin_to_foot = jr.as_d(l_origin_to_foot)
    let l_sensor = jr.as_d(l_sensor)
        let l_body = jr.call(this, "body_1", [l_layer])
        let l_any_type = jr.get_field(l_layer, "gdObject")
        let l_foot = jr.as_d(jr.to_d(jr.get_field(l_any_type, "height")))
        case jr.truth(l_controls) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "left") }, fn(jv) { jr.bor(jv, jr.call(l_state, "held_1", [jr.JStr("Left")])) }, fn(jv) { jr.set_field(l_body, "left", jv) })
            jr.compound(fn() { jr.get_field(l_body, "right") }, fn(jv) { jr.bor(jv, jr.call(l_state, "held_1", [jr.JStr("Right")])) }, fn(jv) { jr.set_field(l_body, "right", jv) })
            jr.compound(fn() { jr.get_field(l_body, "jump") }, fn(jv) { jr.bor(jv, jr.call(l_state, "held_1", [jr.JStr("Space")])) }, fn(jv) { jr.set_field(l_body, "jump", jv) })
            Nil
        }
            False -> Nil
        }
        case jr.truth(case jr.truth(jr.ne(jr.call_static("Math", "round_1", [jr.get_field(l_body, "x")]), jr.call(l_layer, "getXP_0", []))) { True -> jr.JBool(True) False -> jr.ne(jr.call_static("Math", "round_1", [jr.get_field(l_body, "y")]), jr.call(l_layer, "getYP_0", [])) }) {
            True -> {
            jr.set_field(l_body, "x", jr.call(l_layer, "getXP_0", []))
            jr.set_field(l_body, "y", jr.call(l_layer, "getYP_0", []))
            jr.set_field(l_body, "grounded", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.get_field(l_body, "placed"))) {
            True -> {
            jr.compound(fn() { jr.get_field(l_body, "y") }, fn(jv) { jr.sub(jv, jr.sub(l_foot, l_origin_to_foot)) }, fn(jv) { jr.set_field(l_body, "y", jv) })
            jr.set_field(l_body, "placed", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        let l_direction = jr.as_i(jr.sub(case jr.truth(jr.get_field(l_body, "right")) { True -> jr.JInt(1) False -> jr.JInt(0) }, case jr.truth(jr.get_field(l_body, "left")) { True -> jr.JInt(1) False -> jr.JInt(0) }))
        case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(l_body, "jump"))) { True -> jr.get_field(l_body, "previousJump") False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(l_body, "vy"), jr.mul(jr.neg(l_jump), l_jump_reducer)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_body, "vy", jr.mul(jr.neg(l_jump), l_jump_reducer))
            Nil
        }
            False -> Nil
        }
        let l_steps = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.call_static("Math", "min_2", [jr.JInt(100), l_milliseconds]), jr.JDouble(8.0))]))]))
        let l_dt = jr.as_d(jr.div(jr.mul(jr.call_static("Math", "min_2", [jr.JInt(100), l_milliseconds]), jr.JDouble(0.001)), l_steps))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_steps) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_bottom = jr.as_d(jr.add(jr.get_field(l_body, "y"), l_foot))
            let l_rate = jr.as_d(case jr.truth(jr.get_field(l_body, "grounded")) { True -> case jr.truth(jr.eq(l_direction, jr.JInt(0))) { True -> l_friction False -> case jr.truth(jr.lt(jr.mul(jr.get_field(l_body, "vx"), l_direction), jr.JInt(0))) { True -> l_braking False -> l_acceleration } } False -> l_air_acceleration })
            case jr.truth(case jr.truth(jr.ne(l_direction, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.get_field(l_body, "grounded") }) {
                True -> {
                jr.set_field(l_body, "vx", jr.call_static("GDHedgehogMotion", "approach_3", [jr.get_field(l_body, "vx"), jr.mul(jr.to_d(l_direction), l_max_speed), jr.mul(l_rate, l_dt)]))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(l_body, "grounded")) { True -> jr.get_field(l_body, "jump") False -> jr.JBool(False) }) { True -> jr.not(jr.get_field(l_body, "previousJump")) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_body, "vy", jr.neg(l_jump))
                jr.set_field(l_body, "grounded", jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            let l_dx = jr.as_d(jr.mul(jr.get_field(l_body, "vx"), l_dt))
            jr.compound(fn() { jr.get_field(l_body, "x") }, fn(jv) { jr.add(jv, l_dx) }, fn(jv) { jr.set_field(l_body, "x", jv) })
            jr.set_field(l_body, "vy", jr.call_static("Math", "min_2", [l_fall_limit, jr.add(jr.get_field(l_body, "vy"), jr.mul(l_gravity, l_dt))]))
            let l_dy = jr.as_d(jr.mul(jr.get_field(l_body, "vy"), l_dt))
            let l_snap = jr.as_d(case jr.truth(jr.get_field(l_body, "grounded")) { True -> jr.call_static("Math", "max_2", [jr.JInt(3), jr.add(jr.call_static("Math", "abs_1", [l_dx]), jr.JInt(1))]) False -> jr.JInt(1) })
            let l_surface = jr.as_d(jr.call(l_profile, "support_4", [jr.add(jr.get_field(l_body, "x"), l_sensor), l_bottom, l_snap, jr.call_static("Math", "max_2", [l_snap, l_dy])]))
            case jr.truth(case jr.truth(jr.ge(jr.get_field(l_body, "vy"), jr.JInt(0))) { True -> jr.call_static("Double", "isFinite_1", [l_surface]) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_body, "y", jr.sub(l_surface, l_foot))
                jr.set_field(l_body, "vy", jr.JInt(0))
                jr.set_field(l_body, "grounded", jr.JBool(True))
                Nil
            }
                False -> {
                jr.set_field(l_body, "grounded", jr.JBool(False))
                jr.compound(fn() { jr.get_field(l_body, "y") }, fn(jv) { jr.add(jv, l_dy) }, fn(jv) { jr.set_field(l_body, "y", jv) })
                Nil
            }
            }
            Nil
        })
            Nil
        }
        jr.call(l_any_type, "setX_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_body, "x")]))])
        jr.call(l_any_type, "setY_1", [jr.to_i(jr.call_static("Math", "round_1", [jr.get_field(l_body, "y")]))])
        jr.call(l_layer, "updatePosition_0", [])
        let l_prefix = jr.concat(jr.concat(jr.JStr("__behavior."), l_name), jr.JStr("."))
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("GroundSpeed")), jr.get_field(l_body, "vx")])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("SpeedX")), jr.get_field(l_body, "vx")])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("SpeedY")), jr.get_field(l_body, "vy")])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("IsOnFloor")), jr.get_field(l_body, "grounded")])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("IsJumping")), case jr.truth(jr.not(jr.get_field(l_body, "grounded"))) { True -> jr.lt(jr.get_field(l_body, "vy"), jr.JInt(0)) False -> jr.JBool(False) }])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("IsLeftKeyPressed")), jr.get_field(l_body, "left")])
        jr.call(jr.get_field(l_state, "variables"), "set_3", [l_any_type, jr.concat(l_prefix, jr.JStr("IsRightKeyPressed")), jr.get_field(l_body, "right")])
        jr.set_field(l_body, "previousJump", jr.get_field(l_body, "jump"))
        jr.set_field(l_body, "left", jr.JBool(False))
        jr.set_field(l_body, "right", jr.JBool(False))
        jr.set_field(l_body, "jump", jr.JBool(False))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDHedgehogMotion",
        "org.allbinary.game.canvas.GDHedgehogMotion",
        "Object",
        [],
        False,
        [#("bodies", jr.JNull)],
        [],
        [
            jr.Method("body_1", ["GDGameLayer"], False, c1_m4__body), 
            jr.Method("reset_0", [], False, c1_m5__reset), 
            jr.Method("control_2", ["GDGameLayer", "String"], False, c1_m6__control), 
            jr.Method("approach_3", ["double", "double", "double"], True, c1_m7__approach), 
            jr.Method("step_17", ["GDGameLayer", "GDInstructionState", "GDHedgehogMotion$Profile", "long", "String", "boolean", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double"], False, c1_m8__step), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDHedgehogMotion$Body

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "x", jr.as_d(jr.call(l_layer, "getXP_0", [])))
            jr.set_field(this, "y", jr.as_d(jr.call(l_layer, "getYP_0", [])))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDHedgehogMotion$Body",
        "org.allbinary.game.canvas.GDHedgehogMotion$Body",
        "Object",
        [],
        False,
        [#("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("vx", jr.JDouble(0.0)), #("vy", jr.JDouble(0.0)), #("grounded", jr.JBool(False)), #("placed", jr.JBool(False)), #("left", jr.JBool(False)), #("right", jr.JBool(False)), #("jump", jr.JBool(False)), #("previousJump", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_1", ["GDGameLayer"], False, c2_jinit11)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDHedgehogMotion$Profile

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "edges", jr.new("ArrayList", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m3__support(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_bottom, l_above, l_below] = jargs
    let l_x = jr.as_d(l_x)
    let l_bottom = jr.as_d(l_bottom)
    let l_above = jr.as_d(l_above)
    let l_below = jr.as_d(l_below)
            let l_nearest = jr.cell(jr.as_d(jr.get_static("Double", "POSITIVE_INFINITY")))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "edges"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_edge = jr.call(jr.get_field(this, "edges"), "get_1", [jr.get(l_i)])
                case jr.truth(case jr.truth(jr.lt(l_x, jr.to_d(jr.aget(l_edge, jr.JInt(0))))) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.to_d(jr.aget(l_edge, jr.JInt(2)))) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_y = jr.as_d(jr.add(jr.to_d(jr.aget(l_edge, jr.JInt(1))), jr.div(jr.mul(jr.sub(l_x, jr.to_d(jr.aget(l_edge, jr.JInt(0)))), jr.to_d(jr.sub(jr.aget(l_edge, jr.JInt(3)), jr.aget(l_edge, jr.JInt(1))))), jr.to_d(jr.sub(jr.aget(l_edge, jr.JInt(2)), jr.aget(l_edge, jr.JInt(0)))))))
                case jr.truth(case jr.truth(jr.le(jr.sub(l_bottom, l_above), l_y)) { True -> jr.le(l_y, jr.add(l_bottom, l_below)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set(l_nearest, jr.as_d(jr.call_static("Math", "min_2", [jr.get(l_nearest), l_y])))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
    jr.as_d(jr.get(l_nearest))
}

fn c3_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_encoded] = jargs
    jr.super_init("Object", this, [])
    c3_jfields(this)
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.while_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_encoded, "length_0", [])) }, fn() {
                let l_edge = jr.new_array("I", 1, [jr.JInt(4)])
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_edge)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_end = jr.as_i(jr.call(l_encoded, "indexOf_2", [jr.JChar(44), jr.get(l_index)]))
                    jr.aset(l_edge, jr.get(l_i), jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.call(l_encoded, "substring_2", [jr.get(l_index), l_end])])))
                    jr.set(l_index, jr.as_i(jr.add(l_end, jr.JInt(1))))
                    Nil
                })
                    Nil
                }
                jr.call(jr.get_field(this, "edges"), "add_1", [l_edge])
                Nil
            })
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDHedgehogMotion$Profile",
        "org.allbinary.game.canvas.GDHedgehogMotion$Profile",
        "Object",
        [],
        False,
        [#("edges", jr.JNull)],
        [],
        [
            jr.Method("support_4", ["double", "double", "double", "double"], False, c3_m3__support), 
            jr.Method("jinit_1", ["String"], False, c3_jinit2)],
        c3_jfields,
        c3_jclinit,
    )
}

