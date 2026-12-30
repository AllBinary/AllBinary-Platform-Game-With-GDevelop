// Generated Code Do Not Modify
// package org.allbinary.game.layout
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDVideoTimeline

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDVideoTimeline", "EMPTY", jr.new("GDVideoTimeline", [jr.JInt(0), jr.JInt(1), jr.JInt(1), jr.JBool(False), jr.JInt(0)]))
    jr.JNull
}

fn c1_m13__togglerequested(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_down] = jargs
        let l_edge = case jr.truth(case jr.truth(l_down) { True -> jr.not(jr.get_field(this, "toggleHeld")) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(this, "frames"), jr.JInt(0)) False -> jr.JBool(False) }
        case jr.truth(l_edge) {
            True -> {
            jr.set_field(this, "playingAtToggle", jr.get_field(this, "playing"))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "toggleHeld", case jr.truth(l_down) { True -> jr.gt(jr.get_field(this, "frames"), jr.JInt(0)) False -> jr.JBool(False) })
    l_edge
}

fn c1_m14__play(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "frames"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(jr.get_field(this, "time"), jr.call(this, "duration_0", []))) {
            True -> {
            jr.set_field(this, "time", jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "playing", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m15__pause(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "playing", jr.JBool(False))
    jr.JNull
}

fn c1_m16__playing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "playing")
}

fn c1_m17__wasplaying(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "playingAtToggle")
}

fn c1_m18__looping(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "loop")
}

fn c1_m19__muted(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "muted")
}

fn c1_m20__loop(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_enabled] = jargs
        case jr.truth(jr.gt(jr.get_field(this, "frames"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "loop", l_enabled)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m21__mute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_enabled] = jargs
        case jr.truth(jr.gt(jr.get_field(this, "frames"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "muted", l_enabled)
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m22__volume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    let l_value = jr.as_d(l_value)
        case jr.truth(jr.gt(jr.get_field(this, "frames"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "volume", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), l_value])])))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m23__volume(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "volume"))
}

fn c1_m24__duration(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.div(jr.to_d(jr.get_field(this, "frames")), jr.get_field(this, "rate")))
}

fn c1_m25__time(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "time"))
}

fn c1_m26__seek(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_seconds] = jargs
    let l_seconds = jr.as_d(l_seconds)
        case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "frames"), jr.JInt(0))) { True -> jr.not(jr.call_static("Double", "isNaN_1", [l_seconds])) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "time", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.call(this, "duration_0", []), l_seconds])])))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m27__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_milliseconds] = jargs
    let l_milliseconds = jr.as_j(l_milliseconds)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "playing"))) { True -> jr.JBool(True) False -> jr.le(l_milliseconds, jr.JLong(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.compound(fn() { jr.get_field(this, "time") }, fn(jv) { jr.add(jv, jr.mul(jr.to_d(l_milliseconds), jr.JDouble(0.001))) }, fn(jv) { jr.set_field(this, "time", jv) })
            case jr.truth(jr.ge(jr.get_field(this, "time"), jr.call(this, "duration_0", []))) {
            True -> {
            case jr.truth(jr.get_field(this, "loop")) {
                True -> {
                jr.compound(fn() { jr.get_field(this, "time") }, fn(jv) { jr.rem(jv, jr.call(this, "duration_0", [])) }, fn(jv) { jr.set_field(this, "time", jv) })
                Nil
            }
                False -> {
                jr.set_field(this, "time", jr.as_d(jr.call(this, "duration_0", [])))
                jr.set_field(this, "playing", jr.JBool(False))
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m28__frame(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "frames"), jr.JInt(1)), jr.to_i(jr.mul(jr.get_field(this, "time"), jr.get_field(this, "rate")))])]))
}

fn c1_m29__strip(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.div(jr.call(this, "frame_0", []), jr.get_field(this, "stripSize")))
}

fn c1_m30__offset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.rem(jr.call(this, "frame_0", []), jr.get_field(this, "stripSize")))
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frames, l_strip_size, l_rate, l_loop, l_volume] = jargs
    let l_frames = jr.as_i(l_frames)
    let l_strip_size = jr.as_i(l_strip_size)
    let l_rate = jr.as_d(l_rate)
    let l_volume = jr.as_d(l_volume)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        case jr.truth(case jr.truth(case jr.truth(jr.lt(l_frames, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_strip_size, jr.JInt(1)) }) { True -> jr.JBool(True) False -> jr.not(jr.gt(l_rate, jr.JDouble(0.0))) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Invalid video dimensions")]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "frames", jr.as_i(l_frames))
        jr.set_field(this, "stripSize", jr.as_i(l_strip_size))
        jr.set_field(this, "rate", jr.as_d(l_rate))
        jr.set_field(this, "loop", l_loop)
        jr.set_field(this, "volume", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), l_volume])])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDVideoTimeline",
        "org.allbinary.game.layout.GDVideoTimeline",
        "Object",
        [],
        False,
        [#("frames", jr.JInt(0)), #("stripSize", jr.JInt(0)), #("rate", jr.JDouble(0.0)), #("time", jr.JDouble(0.0)), #("playing", jr.JBool(False)), #("loop", jr.JBool(False)), #("muted", jr.JBool(False)), #("toggleHeld", jr.JBool(False)), #("playingAtToggle", jr.JBool(False)), #("volume", jr.JDouble(0.0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("toggleRequested_1", ["boolean"], False, c1_m13__togglerequested), 
            jr.Method("play_0", [], False, c1_m14__play), 
            jr.Method("pause_0", [], False, c1_m15__pause), 
            jr.Method("playing_0", [], False, c1_m16__playing), 
            jr.Method("wasPlaying_0", [], False, c1_m17__wasplaying), 
            jr.Method("looping_0", [], False, c1_m18__looping), 
            jr.Method("muted_0", [], False, c1_m19__muted), 
            jr.Method("loop_1", ["boolean"], False, c1_m20__loop), 
            jr.Method("mute_1", ["boolean"], False, c1_m21__mute), 
            jr.Method("volume_1", ["double"], False, c1_m22__volume), 
            jr.Method("volume_0", [], False, c1_m23__volume), 
            jr.Method("duration_0", [], False, c1_m24__duration), 
            jr.Method("time_0", [], False, c1_m25__time), 
            jr.Method("seek_1", ["double"], False, c1_m26__seek), 
            jr.Method("advance_1", ["long"], False, c1_m27__advance), 
            jr.Method("frame_0", [], False, c1_m28__frame), 
            jr.Method("strip_0", [], False, c1_m29__strip), 
            jr.Method("offset_0", [], False, c1_m30__offset), 
            jr.Method("jinit_5", ["int", "int", "double", "boolean", "double"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

