// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFlashTransition

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "row", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDFlashTransition", "NONE", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m11__ended(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.ge(jr.sub(jr.call(jr.get_field(this, "clock"), "sceneTime_0", []), jr.get_field(this, "start")), jr.get_field(this, "duration"))
}

fn c1_m12__progress(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_elapsed = jr.as_j(jr.call_static("Math", "max_2", [jr.JLong(0), jr.sub(jr.call(jr.get_field(this, "clock"), "sceneTime_0", []), jr.get_field(this, "start"))]))
            let l_t = jr.as_d(case jr.truth(jr.eq(jr.get_field(this, "duration"), jr.JLong(0))) { True -> jr.JInt(1) False -> jr.call_static("Math", "min_2", [jr.JDouble(1.0), jr.div(jr.to_d(l_elapsed), jr.to_d(jr.get_field(this, "duration")))]) })
            case jr.truth(jr.call(jr.get_field(this, "direction"), "equals_1", [jr.JStr("Backward")])) {
            True -> {
            jr.ret(jr.as_d(jr.sub(jr.JDouble(1.0), l_t)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "direction"), "equals_1", [jr.JStr("Both")])) {
            True -> {
            jr.ret(jr.as_d(jr.call_static("Math", "min_2", [jr.mul(jr.JDouble(2.0), l_t), jr.mul(jr.JDouble(2.0), jr.sub(jr.JDouble(1.0), l_t))])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(l_t))
        jr.JNull
    })
}

fn c1_m13__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.method(fn() {
            let l_progress = jr.as_d(jr.call(this, "progress_0", []))
            case jr.truth(jr.le(l_progress, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_left = jr.as_i(jr.call(l_graphics, "getClipX_0", []))
            let l_top = jr.as_i(jr.call(l_graphics, "getClipY_0", []))
            let l_width = jr.as_i(jr.call(l_graphics, "getClipWidth_0", []))
            let l_height = jr.as_i(jr.call(l_graphics, "getClipHeight_0", []))
            case jr.truth(case jr.truth(jr.le(l_width, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_alpha = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Flash")])) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_progress, jr.to_d(jr.get_field(this, "opacity")))])) False -> jr.get_field(this, "opacity") })
            case jr.truth(jr.eq(l_alpha, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_w = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Horizontal")])) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_progress, jr.to_d(l_width))])) False -> l_width })
            let l_h = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Vertical")])) { True -> jr.to_i(jr.call_static("Math", "round_1", [jr.mul(l_progress, jr.to_d(l_height))])) False -> l_height })
            case jr.truth(case jr.truth(jr.eq(l_w, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.eq(l_h, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_circle = case jr.truth(jr.call(jr.get_field(this, "type"), "equals_1", [jr.JStr("Circular")])) { True -> jr.lt(l_progress, jr.JDouble(1.0)) False -> jr.JBool(False) }
            let l_radius = jr.as_i(jr.to_i(jr.call_static("Math", "ceil_1", [jr.mul(jr.add(jr.mul(jr.call_static("Math", "hypot_2", [l_width, l_height]), jr.JDouble(0.5)), jr.JDouble(1.0)), l_progress)])))
            case jr.truth(jr.eq(l_alpha, jr.JInt(255))) {
            True -> {
            let l_original = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            jr.try_catch(fn() {
                jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "color"))])
                case jr.truth(l_circle) {
                    True -> {
                    jr.call(l_graphics, "fillArc_6", [jr.sub(jr.add(l_left, jr.div(l_width, jr.JInt(2))), l_radius), jr.sub(jr.add(l_top, jr.div(l_height, jr.JInt(2))), l_radius), jr.mul(l_radius, jr.JInt(2)), jr.mul(l_radius, jr.JInt(2)), jr.JInt(0), jr.JInt(360)])
                    Nil
                }
                    False -> {
                    jr.call(l_graphics, "fillRect_4", [l_left, l_top, l_w, l_h])
                    Nil
                }
                }
                Nil
            }, [], fn() {
                jr.call(l_graphics, "setColor_1", [l_original])
                Nil
            })
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "row")), l_w)) {
            True -> {
            jr.set_field(this, "row", jr.new_array("I", 1, [l_w]))
            Nil
        }
            False -> Nil
        }
            jr.call_static("Arrays", "fill_2", [jr.get_field(this, "row"), jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.get_field(this, "color"))])
            {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_y), l_h) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            let l_inset = jr.cell(jr.as_i(jr.JInt(0)))
            case jr.truth(l_circle) {
                True -> {
                let l_dy = jr.as_i(jr.sub(jr.get(l_y), jr.div(l_height, jr.JInt(2))))
                case jr.truth(jr.ge(jr.call_static("Math", "abs_1", [l_dy]), l_radius)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_half = jr.as_i(jr.to_i(jr.call_static("Math", "sqrt_1", [jr.sub(jr.mul(jr.to_d(l_radius), jr.to_d(l_radius)), jr.mul(jr.to_d(l_dy), jr.to_d(l_dy)))])))
                jr.set(l_inset, jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.div(l_width, jr.JInt(2)), l_half)])))
                Nil
            }
                False -> Nil
            }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "row"), jr.JInt(0), l_w, jr.add(l_left, jr.get(l_inset)), jr.add(l_top, jr.get(l_y)), jr.sub(l_w, jr.mul(jr.JInt(2), jr.get(l_inset))), jr.JInt(1), jr.JBool(True)])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_clock, l_color, l_seconds, l_type, l_direction, l_opacity] = jargs
    let l_color = jr.as_i(l_color)
    let l_seconds = jr.as_d(l_seconds)
    let l_opacity = jr.as_i(l_opacity)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "clock", l_clock)
        jr.set_field(this, "start", jr.as_j(jr.call(l_clock, "sceneTime_0", [])))
        jr.set_field(this, "duration", jr.as_j(jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "round_1", [jr.mul(l_seconds, jr.JDouble(1000.0))])])))
        jr.set_field(this, "color", jr.as_i(jr.band(l_color, jr.JInt(jr.wrap_i(0xffffff)))))
        jr.set_field(this, "opacity", jr.as_i(case jr.truth(jr.le(l_opacity, jr.JInt(0))) { True -> jr.JInt(255) False -> jr.call_static("Math", "min_2", [jr.JInt(255), l_opacity]) }))
        jr.set_field(this, "type", case jr.truth(jr.call(l_type, "isEmpty_0", [])) { True -> jr.JStr("Flash") False -> l_type })
        jr.set_field(this, "direction", l_direction)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFlashTransition",
        "org.allbinary.game.canvas.GDFlashTransition",
        "Object",
        [],
        False,
        [#("clock", jr.JNull), #("start", jr.JLong(0)), #("duration", jr.JLong(0)), #("color", jr.JInt(0)), #("opacity", jr.JInt(0)), #("type", jr.JNull), #("direction", jr.JNull), #("row", jr.JNull)],
        [#("NONE", jr.JNull)],
        [
            jr.Method("ended_0", [], False, c1_m11__ended), 
            jr.Method("progress_0", [], False, c1_m12__progress), 
            jr.Method("paint_1", ["Graphics"], False, c1_m13__paint), 
            jr.Method("jinit_6", ["GDInstructionState", "int", "double", "String", "String", "int"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

