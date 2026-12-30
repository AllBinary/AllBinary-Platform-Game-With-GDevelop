// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDDeviceVibration

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pattern", jr.get_static("GDDeviceVibration", "EMPTY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDDeviceVibration", "output", jr.new("GDDeviceVibration$Output", []))
    jr.set_static("GDDeviceVibration", "EMPTY", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m4__installplatform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_output] = jargs
        jr.set_static("GDDeviceVibration", "output", l_output)
        jr.set_static("GDDeviceVibration", "platformInstalled", jr.JBool(True))
    jr.JNull
}

fn c1_m5__installdisplay(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_output] = jargs
        case jr.truth(jr.not(jr.get_static("GDDeviceVibration", "platformInstalled"))) {
            True -> {
            jr.set_static("GDDeviceVibration", "output", l_output)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m12__pulsecount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "pulseCount"))
}

fn c1_m13__lastpulse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "lastPulse"))
}

fn c1_m14__active(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.lt(jr.get_field(this, "index"), jr.alen(jr.get_field(this, "pattern")))
}

fn c1_m15__stop(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.call(this, "active_0", [])) {
            True -> {
            jr.call(jr.get_static("GDDeviceVibration", "output"), "vibrate_1", [jr.JInt(0)])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "pattern", jr.get_static("GDDeviceVibration", "EMPTY"))
        jr.set_field(this, "index", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "remaining", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m16__start(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_duration] = jargs
    let l_duration = jr.as_i(l_duration)
        jr.call(this, "stop_0", [])
        case jr.truth(jr.gt(l_duration, jr.JInt(0))) {
            True -> {
            jr.call(this, "play_1", [jr.array_of("I", [l_duration])])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__startpattern(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text] = jargs
    jr.method(fn() {
            let l_parts = jr.call(l_text, "split_2", [jr.JStr(","), jr.JInt(-1)])
            let l_values = jr.new_array("I", 1, [jr.alen(l_parts)])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_parts)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.try_catch(fn() {
                jr.aset(l_values, jr.get(l_i), jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Integer", "parseInt_1", [jr.call(jr.aget(l_parts, jr.get(l_i)), "trim_0", [])])])))
                Nil
            }, [#(["NumberFormatException"], fn(l_invalid) { {
                jr.ret(jr.JNull)
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
            jr.call(this, "stop_0", [])
            jr.call(this, "play_1", [l_values])
        jr.JNull
    })
}

fn c1_m18__play(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_values] = jargs
        jr.set_field(this, "pattern", l_values)
        jr.set_field(this, "remaining", jr.as_i(jr.aget(l_values, jr.JInt(0))))
        jr.call(this, "advance_2", [jr.JInt(0), jr.JBool(True)])
    jr.JNull
}

fn c1_m19__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
        case jr.truth(jr.gt(l_elapsed, jr.JLong(0))) {
            True -> {
            jr.call(this, "advance_2", [l_elapsed, jr.JBool(False)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m20__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_elapsed, l_starting] = jargs
    let l_elapsed = jr.as_j(l_elapsed)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "active_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_previous = jr.as_i(jr.get_field(this, "index"))
            let l_delta = jr.cell(jr.as_j(jr.call_static("Math", "max_2", [jr.JLong(0), l_elapsed])))
            jr.while_simple(fn() { case jr.truth(jr.call(this, "active_0", [])) { True -> jr.ge(jr.get(l_delta), jr.to_j(jr.get_field(this, "remaining"))) False -> jr.JBool(False) } }, fn() {
            jr.compound(fn() { jr.get(l_delta) }, fn(jv) { jr.sub(jv, jr.to_j(jr.get_field(this, "remaining"))) }, fn(jv) { jr.set(l_delta, jv) })
            jr.incr(fn() { jr.get_field(this, "index") }, fn(jv) { jr.set_field(this, "index", jv) }, 1, True)
            case jr.truth(jr.call(this, "active_0", [])) {
                True -> {
                jr.set_field(this, "remaining", jr.as_i(jr.aget(jr.get_field(this, "pattern"), jr.get_field(this, "index"))))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            case jr.truth(jr.not(jr.call(this, "active_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "remaining") }, fn(jv) { jr.sub(jv, jr.to_i(jr.get(l_delta))) }, fn(jv) { jr.set_field(this, "remaining", jv) })
            case jr.truth(case jr.truth(jr.eq(jr.band(jr.get_field(this, "index"), jr.JInt(1)), jr.JInt(0))) { True -> case jr.truth(jr.ne(l_previous, jr.get_field(this, "index"))) { True -> jr.JBool(True) False -> l_starting } False -> jr.JBool(False) }) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "pulseCount") }, fn(jv) { jr.set_field(this, "pulseCount", jv) }, 1, True)
            jr.set_field(this, "lastPulse", jr.as_i(jr.aget(jr.get_field(this, "pattern"), jr.get_field(this, "index"))))
            jr.call(jr.get_static("GDDeviceVibration", "output"), "vibrate_1", [jr.get_field(this, "remaining")])
            Nil
        }
            False -> Nil
        }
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
        "GDDeviceVibration",
        "org.allbinary.game.canvas.GDDeviceVibration",
        "Object",
        [],
        False,
        [#("pattern", jr.JNull), #("index", jr.JInt(0)), #("remaining", jr.JInt(0)), #("pulseCount", jr.JInt(0)), #("lastPulse", jr.JInt(0))],
        [#("output", jr.JNull), #("platformInstalled", jr.JBool(False)), #("EMPTY", jr.JNull)],
        [
            jr.Method("installPlatform_1", ["GDDeviceVibration$Output"], True, c1_m4__installplatform), 
            jr.Method("installDisplay_1", ["GDDeviceVibration$Output"], True, c1_m5__installdisplay), 
            jr.Method("pulseCount_0", [], False, c1_m12__pulsecount), 
            jr.Method("lastPulse_0", [], False, c1_m13__lastpulse), 
            jr.Method("active_0", [], False, c1_m14__active), 
            jr.Method("stop_0", [], False, c1_m15__stop), 
            jr.Method("start_1", ["int"], False, c1_m16__start), 
            jr.Method("startPattern_1", ["String"], False, c1_m17__startpattern), 
            jr.Method("play_1", ["intArr"], False, c1_m18__play), 
            jr.Method("advance_1", ["long"], False, c1_m19__advance), 
            jr.Method("advance_2", ["long", "boolean"], False, c1_m20__advance), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDDeviceVibration$Output

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__vibrate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_milliseconds] = jargs
    let l_milliseconds = jr.as_i(l_milliseconds)
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDDeviceVibration$Output",
        "org.allbinary.game.canvas.GDDeviceVibration$Output",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("vibrate_1", ["int"], False, c2_m1__vibrate), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

