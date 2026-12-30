// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPlatformerTrajectory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__jumpy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time, l_sustain, l_speed, l_gravity, l_max_fall] = jargs
    let l_time = jr.as_d(l_time)
    let l_sustain = jr.as_d(l_sustain)
    let l_speed = jr.as_d(l_speed)
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    jr.method(fn() {
            case jr.truth(jr.le(l_gravity, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.mul(jr.neg(l_speed), l_time)))
            Nil
        }
            False -> Nil
        }
            let l_fall_time = jr.as_d(jr.call_static("Math", "min_2", [l_time, jr.div(l_max_fall, l_gravity)]))
            let l_falling = jr.as_d(jr.add(jr.div(jr.mul(jr.mul(l_gravity, l_fall_time), l_fall_time), jr.JDouble(2.0)), jr.mul(l_max_fall, jr.sub(l_time, l_fall_time))))
            let l_held = jr.as_d(jr.call_static("Math", "min_2", [l_time, l_sustain]))
            let l_decay = jr.as_d(jr.call_static("Math", "min_2", [jr.sub(l_time, l_held), jr.div(l_speed, l_gravity)]))
            jr.ret(jr.as_d(jr.add(jr.sub(l_falling, jr.mul(l_speed, jr.add(l_held, l_decay))), jr.div(jr.mul(jr.mul(l_gravity, l_decay), l_decay), jr.JDouble(2.0)))))
        jr.JNull
    })
}

fn c1_m3__peaktime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_sustain, l_speed, l_gravity, l_max_fall] = jargs
    let l_sustain = jr.as_d(l_sustain)
    let l_speed = jr.as_d(l_speed)
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    jr.method(fn() {
            case jr.truth(jr.le(l_gravity, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.le(l_speed, jr.call_static("Math", "min_2", [l_max_fall, jr.mul(l_gravity, l_sustain)]))) {
            True -> {
            jr.ret(jr.as_d(jr.div(l_speed, l_gravity)))
            Nil
        }
            False -> Nil
        }
            let l_peak = jr.as_d(jr.div(jr.add(l_sustain, jr.div(l_speed, l_gravity)), jr.JDouble(2.0)))
            case jr.truth(jr.le(l_peak, jr.div(l_max_fall, l_gravity))) {
            True -> {
            jr.ret(jr.as_d(l_peak))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.add(l_sustain, jr.div(jr.sub(l_speed, l_max_fall), l_gravity))))
        jr.JNull
    })
}

fn c1_m4__speedforheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_height, l_sustain, l_gravity, l_max_fall] = jargs
    let l_height = jr.as_d(l_height)
    let l_sustain = jr.as_d(l_sustain)
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    jr.method(fn() {
            case jr.truth(jr.le(l_gravity, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_energy = jr.as_d(jr.mul(jr.mul(jr.JInt(2), jr.call_static("Math", "abs_1", [l_height])), l_gravity))
            let l_held_speed = jr.as_d(jr.call_static("Math", "sqrt_1", [l_energy]))
            let l_change = jr.as_d(jr.mul(l_gravity, l_sustain))
            case jr.truth(jr.le(l_held_speed, jr.call_static("Math", "min_2", [l_change, l_max_fall]))) {
            True -> {
            jr.ret(jr.as_d(l_held_speed))
            Nil
        }
            False -> Nil
        }
            let l_common = jr.as_d(jr.call_static("Math", "sqrt_1", [jr.mul(jr.JDouble(2.0), jr.add(jr.mul(l_change, l_change), l_energy))]))
            case jr.truth(jr.le(l_common, jr.mul(jr.JDouble(2.0), l_max_fall))) {
            True -> {
            jr.ret(jr.as_d(jr.sub(l_common, l_change)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.add(jr.sub(l_max_fall, l_change), jr.call_static("Math", "sqrt_1", [jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.add(jr.mul(l_change, l_change), l_energy), jr.mul(l_max_fall, l_max_fall))])]))))
        jr.JNull
    })
}

fn c1_m5__crossingtime(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_y, l_descending, l_sustain, l_speed, l_gravity, l_max_fall] = jargs
    let l_y = jr.as_d(l_y)
    let l_sustain = jr.as_d(l_sustain)
    let l_speed = jr.as_d(l_speed)
    let l_gravity = jr.as_d(l_gravity)
    let l_max_fall = jr.as_d(l_max_fall)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_gravity, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.le(l_max_fall, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_peak = jr.as_d(jr.call_static("GDPlatformerTrajectory", "peakTime_4", [l_sustain, l_speed, l_gravity, l_max_fall]))
            case jr.truth(jr.le(l_y, jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_peak, l_sustain, l_speed, l_gravity, l_max_fall]))) {
            True -> {
            jr.ret(jr.as_d(l_peak))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(l_descending)) { True -> jr.ge(l_y, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_left = jr.cell(jr.as_d(case jr.truth(l_descending) { True -> l_peak False -> jr.JInt(0) }))
            let l_right = jr.cell(jr.as_d(case jr.truth(l_descending) { True -> jr.call_static("Math", "max_2", [jr.add(l_sustain, jr.div(l_speed, l_gravity)), jr.div(l_max_fall, l_gravity)]) False -> l_peak }))
            case jr.truth(l_descending) {
            True -> {
            let l_terminal_y = jr.as_d(jr.call_static("GDPlatformerTrajectory", "jumpY_5", [jr.get(l_right), l_sustain, l_speed, l_gravity, l_max_fall]))
            case jr.truth(jr.ge(l_y, l_terminal_y)) {
                True -> {
                jr.ret(jr.as_d(jr.add(jr.get(l_right), jr.div(jr.sub(l_y, l_terminal_y), l_max_fall))))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.JInt(48)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_middle = jr.as_d(jr.div(jr.add(jr.get(l_left), jr.get(l_right)), jr.JDouble(2.0)))
            case jr.truth(jr.eq(jr.lt(jr.call_static("GDPlatformerTrajectory", "jumpY_5", [l_middle, l_sustain, l_speed, l_gravity, l_max_fall]), l_y), l_descending)) {
                True -> {
                jr.set(l_left, jr.as_d(l_middle))
                Nil
            }
                False -> {
                jr.set(l_right, jr.as_d(l_middle))
                Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_d(jr.div(jr.add(jr.get(l_left), jr.get(l_right)), jr.JDouble(2.0))))
        jr.JNull
    })
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPlatformerTrajectory",
        "org.allbinary.game.canvas.GDPlatformerTrajectory",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("jumpY_5", ["double", "double", "double", "double", "double"], True, c1_m2__jumpy), 
            jr.Method("peakTime_4", ["double", "double", "double", "double"], True, c1_m3__peaktime), 
            jr.Method("speedForHeight_4", ["double", "double", "double", "double"], True, c1_m4__speedforheight), 
            jr.Method("crossingTime_6", ["double", "boolean", "double", "double", "double", "double"], True, c1_m5__crossingtime), 
            jr.Method("jinit_0", [], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

