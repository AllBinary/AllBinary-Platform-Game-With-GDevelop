// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFlash

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "effect", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m13__running(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "running")
}

fn c1_m14__period(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "halfPeriod"))
}

fn c1_m15__period(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
        jr.set_field(this, "halfPeriod", jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.001), l_seconds])))
    jr.JNull
}

fn c1_m16__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_seconds, l_tint, l_target, l_effect] = jargs
    let l_seconds = jr.as_d(l_seconds)
    let l_target = jr.as_d(l_target)
        case jr.truth(case jr.truth(jr.get_field(this, "running")) { True -> jr.not(jr.call(jr.get_field(this, "effect"), "equals_1", [l_effect])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "stop_2", [l_layer, l_state])
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.get_field(this, "running"))) {
            True -> {
            jr.set_field(this, "color", jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor"))
            jr.set_field(this, "opacity", jr.as_f(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity")))
            jr.set_field(this, "original", case jr.truth(jr.call(jr.get_field(this, "kind"), "equals_1", [jr.JStr("FlashEffect")])) { True -> jr.call_static("Boolean", "parseBoolean_1", [jr.call(jr.call(l_state, "effects_1", [l_layer]), "getOrDefault_2", [l_effect, jr.JStr("false")])]) False -> jr.call(l_layer, "isVisible_0", []) })
            jr.set_field(this, "running", jr.JBool(True))
            jr.set_field(this, "elapsed", jr.as_j(jr.JLong(0)))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "tint", l_tint)
        jr.set_field(this, "effect", l_effect)
        jr.set_field(this, "target", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), l_target])])))
        jr.set_field(this, "duration", jr.as_j(case jr.truth(jr.gt(l_seconds, jr.JDouble(0.0))) { True -> jr.add(jr.get_field(this, "elapsed"), jr.call_static("Math", "max_2", [jr.JLong(1), jr.call_static("Math", "round_1", [jr.mul(l_seconds, jr.JDouble(1000.0))])])) False -> jr.JInt(0) }))
        jr.call(this, "step_3", [l_layer, l_state, jr.JInt(0)])
    jr.JNull
}

fn c1_m17__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state] = jargs
        case jr.truth(jr.get_field(this, "running")) {
            True -> {
            jr.set_field(this, "running", jr.JBool(False))
            jr.call(this, "apply_4", [l_layer, l_state, jr.JBool(False), jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__step(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_delta] = jargs
    let l_delta = jr.as_j(l_delta)
    jr.method(fn() {
            case jr.truth(jr.not(jr.get_field(this, "running"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "elapsed") }, fn(jv) { jr.add(jv, l_delta) }, fn(jv) { jr.set_field(this, "elapsed", jv) })
            case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.ge(jr.get_field(this, "elapsed"), jr.get_field(this, "duration")) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "stop_2", [l_layer, l_state])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_phase = jr.as_d(jr.rem(jr.div(jr.get_field(this, "elapsed"), jr.call_static("Math", "max_2", [jr.JDouble(1.0), jr.mul(jr.JDouble(1000.0), jr.get_field(this, "halfPeriod"))])), jr.JInt(2)))
            let l_t = jr.as_d(case jr.truth(jr.le(l_phase, jr.JDouble(1.0))) { True -> l_phase False -> jr.sub(jr.JDouble(2.0), l_phase) })
            let l_ease = jr.as_d(case jr.truth(jr.lt(l_t, jr.JDouble(0.5))) { True -> jr.mul(jr.mul(jr.mul(jr.JDouble(4.0), l_t), l_t), l_t) False -> jr.sub(jr.JDouble(1.0), jr.mul(jr.mul(jr.mul(jr.JDouble(4.0), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t)), jr.sub(jr.JDouble(1.0), l_t))) })
            jr.call(this, "apply_4", [l_layer, l_state, jr.lt(l_phase, jr.JDouble(1.0)), l_ease])
        jr.JNull
    })
}

fn c1_m19__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_state, l_on, l_ease] = jargs
    let l_ease = jr.as_d(l_ease)
        {
        jr.switch(jr.get_field(this, "kind"), [
        #(False, [jr.JStr("Flash")], fn() {
                jr.call(l_layer, "setVisible_1", [jr.ne(l_on, jr.get_field(this, "original"))])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FlashColor")], fn() {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "basicColor", case jr.truth(l_on) { True -> jr.get_field(this, "tint") False -> jr.get_field(this, "color") })
                jr.call(l_layer, "setBasicColor_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "basicColor")])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FlashOpacity")], fn() {
                jr.set_field(jr.get_field(l_layer, "gdObject"), "opacity", jr.to_f(jr.add(jr.to_d(jr.get_field(this, "opacity")), jr.mul(jr.sub(jr.get_field(this, "target"), jr.to_d(jr.get_field(this, "opacity"))), l_ease))))
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FlashEffect")], fn() {
                jr.call(jr.call(l_state, "effects_1", [l_layer]), "put_2", [jr.get_field(this, "effect"), jr.call_static("Boolean", "toString_1", [jr.ne(l_on, jr.get_field(this, "original"))])])
                jr.brk("")
            Nil
        })])
        Nil
        }
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_period] = jargs
    let l_period = jr.as_d(l_period)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "kind", l_kind)
        jr.set_field(this, "halfPeriod", jr.as_d(l_period))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFlash",
        "org.allbinary.game.canvas.GDFlash",
        "Object",
        [],
        False,
        [#("kind", jr.JNull), #("halfPeriod", jr.JDouble(0.0)), #("elapsed", jr.JLong(0)), #("duration", jr.JLong(0)), #("running", jr.JBool(False)), #("original", jr.JBool(False)), #("opacity", jr.JFloat(0.0)), #("target", jr.JDouble(0.0)), #("color", jr.JNull), #("tint", jr.JNull), #("effect", jr.JNull)],
        [],
        [
            jr.Method("running_0", [], False, c1_m13__running), 
            jr.Method("period_0", [], False, c1_m14__period), 
            jr.Method("period_1", ["double"], False, c1_m15__period), 
            jr.Method("start_6", ["GDGameLayer", "GDInstructionState", "double", "BasicColor", "double", "String"], False, c1_m16__start), 
            jr.Method("stop_2", ["GDGameLayer", "GDInstructionState"], False, c1_m17__stop), 
            jr.Method("step_3", ["GDGameLayer", "GDInstructionState", "long"], False, c1_m18__step), 
            jr.Method("apply_4", ["GDGameLayer", "GDInstructionState", "boolean", "double"], False, c1_m19__apply), 
            jr.Method("jinit_2", ["String", "double"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

