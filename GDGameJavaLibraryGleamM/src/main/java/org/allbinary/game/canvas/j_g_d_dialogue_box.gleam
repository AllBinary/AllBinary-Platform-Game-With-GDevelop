// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDDialogueBox

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "lines", jr.new("ArrayList", []))
    jr.set_field(this, "ids", jr.new("ArrayList", []))
    jr.set_field(this, "labels", jr.new("ArrayList", []))
    jr.set_field(this, "starts", jr.new("ArrayList", []))
    jr.set_field(this, "ends", jr.new("ArrayList", []))
    jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "priorScale", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "picked", jr.JStr(""))
    jr.set_field(this, "inputFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "openedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "pickedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "advancedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "typedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "finishedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDDialogueBox", "EMPTY", jr.new("GDDialogueBox", [jr.JInt(0), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JStr(""), jr.JInt(0), jr.new_array("I", 1, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m38__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "clear_0", [])
        jr.set_field(this, "open", jr.JBool(False))
        jr.set_field(this, "pause", jr.get_field(this, "initialPause"))
        jr.set_field(this, "portrait", jr.get_field(this, "initialPortrait"))
        jr.set_field(this, "speed", jr.as_d(jr.get_field(this, "initialSpeed")))
        jr.set_field(this, "inputFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "openedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "pickedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "finishedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "advancedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "typedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "picked", jr.JStr(""))
    jr.JNull
}

fn c1_m39__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "lines"), "clear_0", [])
        jr.call(jr.get_field(this, "ids"), "clear_0", [])
        jr.call(jr.get_field(this, "labels"), "clear_0", [])
        jr.set_field(this, "current", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "focused", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "revealed", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "layoutDirty", jr.JBool(True))
        jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m40__setpause(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_pause] = jargs
        case jr.truth(case jr.truth(jr.get_field(this, "open")) { True -> jr.ne(jr.get_field(this, "pause"), l_pause) False -> jr.JBool(False) }) {
            True -> {
            case jr.truth(l_pause) {
                True -> {
                jr.set_field(this, "priorScale", jr.as_d(jr.get_field(l_state, "timeScale")))
                jr.set_field(l_state, "timeScale", jr.as_d(jr.JDouble(0.0)))
                Nil
            }
                False -> {
                jr.set_field(l_state, "timeScale", jr.as_d(jr.get_field(this, "priorScale")))
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "pause", l_pause)
    jr.JNull
}

fn c1_m41__setportrait(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_portrait] = jargs
        jr.set_field(this, "portrait", l_portrait)
        jr.set_field(this, "layoutDirty", jr.JBool(True))
    jr.JNull
}

fn c1_m42__setspeed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_speed] = jargs
    let l_speed = jr.as_d(l_speed)
        jr.set_field(this, "speed", jr.as_d(l_speed))
        case jr.truth(jr.le(l_speed, jr.JDouble(0.0))) {
            True -> {
            jr.call(this, "skip_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m43__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
        case jr.truth(case jr.truth(jr.not(jr.get_field(this, "open"))) { True -> jr.get_field(this, "pause") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "priorScale", jr.as_d(jr.get_field(l_state, "timeScale")))
            jr.set_field(l_state, "timeScale", jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "open", jr.JBool(True))
        jr.set_field(this, "openedFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
        jr.set_field(this, "inputFrame", jr.as_j(jr.get_field(this, "openedFrame")))
        jr.set_field(this, "pendingClose", jr.JBool(False))
        jr.set_field(this, "current", jr.as_i(jr.JInt(0)))
        jr.call(this, "loadLine_0", [])
    jr.JNull
}

fn c1_m44__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
        case jr.truth(case jr.truth(jr.get_field(this, "open")) { True -> jr.get_field(this, "pause") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_state, "timeScale", jr.as_d(jr.get_field(this, "priorScale")))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "open", jr.JBool(False))
        jr.set_field(this, "pendingClose", jr.JBool(False))
    jr.JNull
}

fn c1_m45__addline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_speaker, l_body, l_portrait, l_replace] = jargs
        case jr.truth(l_replace) {
            True -> {
            jr.call(this, "clear_0", [])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.get_field(this, "lines"), "add_1", [jr.new("GDDialogueBox$Line", [l_speaker, l_body, l_portrait])])
        jr.set_field(this, "pendingClose", jr.JBool(False))
        case jr.truth(case jr.truth(jr.not(jr.get_field(this, "open"))) { True -> case jr.truth(jr.get_field(this, "openOnAdd")) { True -> jr.JBool(True) False -> l_replace } False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "open_1", [l_state])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.call(jr.get_field(this, "lines"), "size_0", []), jr.JInt(1))) {
            True -> {
            jr.call(this, "loadLine_0", [])
            Nil
        }
            False -> Nil
        }
        }
    jr.JNull
}

fn c1_m46__addchoice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_label] = jargs
        jr.call(jr.get_field(this, "ids"), "add_1", [l_id])
        jr.call(jr.get_field(this, "labels"), "add_1", [l_label])
        jr.set_field(this, "layoutDirty", jr.JBool(True))
    jr.JNull
}

fn c1_m47__loadline(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "focused", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "revealed", jr.as_d(jr.JDouble(0.0)))
        jr.set_field(this, "layoutDirty", jr.JBool(True))
        case jr.truth(jr.le(jr.get_field(this, "speed"), jr.JDouble(0.0))) {
            True -> {
            jr.call(this, "skip_0", [])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m48__skip(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.lt(jr.get_field(this, "current"), jr.call(jr.get_field(this, "lines"), "size_0", []))) {
            True -> {
            jr.set_field(this, "revealed", jr.as_d(jr.to_d(jr.call(jr.get_field(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")]), "body"), "length_0", []))))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m49__typing(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(case jr.truth(jr.get_field(this, "open")) { True -> jr.lt(jr.get_field(this, "current"), jr.call(jr.get_field(this, "lines"), "size_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.get_field(this, "revealed"), jr.to_d(jr.call(jr.get_field(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")]), "body"), "length_0", []))) False -> jr.JBool(False) }
}

fn c1_m50__waiting(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "open")) { True -> jr.not(jr.call(this, "typing_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(jr.add(jr.get_field(this, "current"), jr.JInt(1)), jr.call(jr.get_field(this, "lines"), "size_0", [])) False -> jr.JBool(False) }) { True -> jr.not(jr.call(jr.get_field(this, "ids"), "isEmpty_0", [])) False -> jr.JBool(False) }
}

fn c1_m51__isopen(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "open")
}

fn c1_m52__finished(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "finishedFrame"), l_frame)
}

fn c1_m53__advanced(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "advancedFrame"), l_frame)
}

fn c1_m54__typed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "typedFrame"), l_frame)
}

fn c1_m55__chose(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "pickedFrame"), l_frame)
}

fn c1_m56__picked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    case jr.truth(jr.call(this, "chose_1", [l_frame])) { True -> jr.get_field(this, "picked") False -> jr.JStr("") }
}

fn c1_m57__focusedchoice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.call(this, "waiting_0", [])) { True -> jr.call(jr.get_field(this, "ids"), "get_1", [jr.get_field(this, "focused")]) False -> jr.JStr("") }
}

fn c1_m58__speaker(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.call(jr.get_field(this, "lines"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")]), "speaker") }
}

fn c1_m59__portrait(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.call(jr.get_field(this, "lines"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")]), "portrait") }
}

fn c1_m60__lineindex(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "current"))
}

fn c1_m61__linecount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "lines"), "size_0", []))
}

fn c1_m62__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "open"))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "lines"), "isEmpty_0", []) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(this, "typing_0", [])) {
            True -> {
            jr.call(this, "skip_0", [])
            Nil
        }
            False -> case jr.truth(jr.call(this, "waiting_0", [])) {
            True -> {
            jr.set_field(this, "picked", jr.call(jr.get_field(this, "ids"), "get_1", [jr.get_field(this, "focused")]))
            jr.set_field(this, "pickedFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.call(this, "clear_0", [])
            jr.set_field(this, "pendingClose", jr.get_field(this, "closeAtEnd"))
            Nil
        }
            False -> case jr.truth(jr.lt(jr.add(jr.get_field(this, "current"), jr.JInt(1)), jr.call(jr.get_field(this, "lines"), "size_0", []))) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "current") }, fn(jv) { jr.set_field(this, "current", jv) }, 1, True)
            jr.set_field(this, "advancedFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.call(this, "loadLine_0", [])
            Nil
        }
            False -> {
            jr.set_field(this, "finishedFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.call(this, "clear_0", [])
            case jr.truth(jr.get_field(this, "closeAtEnd")) {
                True -> {
                jr.call(this, "close_1", [l_state])
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_m63__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "open"))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "inputFrame"), l_frame) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "inputFrame", jr.as_j(l_frame))
            case jr.truth(jr.get_field(this, "pendingClose")) {
            True -> {
            jr.call(this, "close_1", [l_state])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(this, "typing_0", [])) {
            True -> {
            let l_before = jr.as_i(jr.to_i(jr.get_field(this, "revealed")))
            jr.set_field(this, "revealed", jr.as_d(jr.call_static("Math", "min_2", [jr.call(jr.get_field(jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")]), "body"), "length_0", []), jr.add(jr.get_field(this, "revealed"), jr.mul(jr.get_field(this, "speed"), jr.get_field(l_state, "dialogueDelta")))])))
            case jr.truth(jr.gt(jr.to_i(jr.get_field(this, "revealed")), l_before)) {
                True -> {
                jr.set_field(this, "typedFrame", jr.as_j(l_frame))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "controls"))) { True -> jr.JBool(True) False -> jr.not(jr.call(l_layer, "isVisible_0", [])) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_state, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")])) }) { True -> jr.JBool(True) False -> jr.lt(jr.sub(l_frame, jr.get_field(this, "openedFrame")), jr.JLong(2)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.get_field(this, "escape")) { True -> jr.call(l_state, "justPressed_1", [jr.JStr("Escape")]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "close_1", [l_state])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(this, "waiting_0", [])) {
            True -> {
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "bounds")), jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.call(jr.get_field(this, "ids"), "size_0", []))))) {
                True -> {
                jr.call(this, "choiceBounds_2", [jr.call(l_layer, "getYP_0", []), jr.new_array("I", 1, [jr.JInt(0)])])
                Nil
            }
                False -> Nil
            }
            let l_hit = jr.as_i(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]))
            case jr.truth(jr.ge(l_hit, jr.JInt(0))) {
                True -> {
                jr.set_field(this, "focused", jr.as_i(l_hit))
                jr.call(this, "advance_1", [l_state])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Up")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("w")]) }) {
                True -> {
                jr.set_field(this, "focused", jr.as_i(jr.rem(jr.sub(jr.add(jr.get_field(this, "focused"), jr.call(jr.get_field(this, "ids"), "size_0", [])), jr.JInt(1)), jr.call(jr.get_field(this, "ids"), "size_0", []))))
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Down")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("s")]) }) {
                True -> {
                jr.set_field(this, "focused", jr.as_i(jr.rem(jr.add(jr.get_field(this, "focused"), jr.JInt(1)), jr.call(jr.get_field(this, "ids"), "size_0", []))))
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }
            False -> case jr.truth(case jr.truth(jr.get_field(this, "anywhere")) { True -> jr.call(l_state, "hasDialogueClick_0", []) False -> jr.call(l_state, "clicked_1", [l_layer]) }) {
            True -> {
            jr.call(this, "advance_1", [l_state])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
        }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Space")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Return")]) }) {
            True -> {
            jr.call(this, "advance_1", [l_state])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m75__choicebounds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_origin_y, l_measured] = jargs
    let l_origin_y = jr.as_i(l_origin_y)
        let l_width = jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "WIDTH")))
        let l_height = jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "HEIGHT")))
        let l_margin = jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "SIDE_MARGIN")))
        let l_h = jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BUTTON_HEIGHT")))
        let l_stack = jr.as_i(jr.sub(jr.mul(jr.call(jr.get_field(this, "ids"), "size_0", []), jr.add(l_h, jr.get_field(this, "spacing"))), jr.get_field(this, "spacing")))
        let l_gap = jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "GAP")))
        let l_top = jr.as_i(case jr.truth(jr.ge(l_origin_y, jr.add(jr.add(l_stack, l_gap), jr.JInt(8)))) { True -> jr.sub(jr.neg(l_stack), l_gap) False -> jr.add(l_height, l_gap) })
        let l_shape = jr.new_array("I", 1, [jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.call(jr.get_field(this, "ids"), "size_0", [])))])
        jr.aset(l_shape, jr.JInt(0), jr.as_i(l_width))
        jr.aset(l_shape, jr.JInt(1), jr.as_i(l_height))
        let l_widest = jr.cell(jr.as_i(jr.JInt(0)))
        jr.for_each_simple(l_measured, fn(l_label) { {
            jr.set(l_widest, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_widest), l_label])))
            Nil
        } })
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "ids"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_w = jr.cell(jr.as_i(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BUTTON_WIDTH"))))
            case jr.truth(case jr.truth(jr.lt(jr.get(l_i), jr.alen(l_measured))) { True -> jr.call(jr.get_field(this, "widthMode"), "startsWith_1", [jr.JStr("Fit to")]) False -> jr.JBool(False) }) {
                True -> {
                let l_text = jr.as_i(case jr.truth(jr.call(jr.get_field(this, "widthMode"), "equals_1", [jr.JStr("Fit to each label")])) { True -> jr.aget(l_measured, jr.get(l_i)) False -> jr.get(l_widest) })
                jr.set(l_w, jr.as_i(jr.call_static("Math", "min_2", [jr.sub(l_width, jr.mul(jr.JInt(2), l_margin)), jr.call_static("Math", "max_2", [jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "MINIMUM_WIDTH")), jr.add(l_text, l_h)])])))
                Nil
            }
                False -> Nil
            }
            let l_start = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.get(l_i), jr.JInt(4))))
            jr.aset(l_shape, l_start, jr.as_i(jr.sub(jr.sub(l_width, l_margin), jr.get(l_w))))
            jr.aset(l_shape, jr.add(l_start, jr.JInt(1)), jr.as_i(jr.add(l_top, jr.mul(jr.get(l_i), jr.add(l_h, jr.get_field(this, "spacing"))))))
            jr.aset(l_shape, jr.add(l_start, jr.JInt(2)), jr.as_i(jr.get(l_w)))
            jr.aset(l_shape, jr.add(l_start, jr.JInt(3)), jr.as_i(l_h))
            Nil
        })
            Nil
        }
        jr.set_field(this, "bounds", l_shape)
    jr.JNull
}

fn c1_m76__layoutbodytext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text, l_font, l_width] = jargs
    let l_width = jr.as_i(l_width)
        jr.call(jr.get_field(this, "starts"), "clear_0", [])
        jr.call(jr.get_field(this, "ends"), "clear_0", [])
        let l_first = jr.cell(jr.as_i(jr.JInt(0)))
        jr.while_simple(fn() { jr.lt(jr.get(l_first), jr.call(l_text, "length_0", [])) }, fn() {
            let l_end = jr.cell(jr.as_i(jr.get(l_first)))
            let l_space = jr.cell(jr.as_i(jr.JInt(-1)))
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.get(l_end), jr.call(l_text, "length_0", []))) { True -> jr.ne(jr.call(l_text, "charAt_1", [jr.get(l_end)]), jr.JChar(10)) False -> jr.JBool(False) } }, fn() {
                case jr.truth(case jr.truth(jr.gt(jr.get(l_end), jr.get(l_first))) { True -> jr.gt(jr.call(l_font, "stringWidth_1", [jr.call(l_text, "substring_2", [jr.get(l_first), jr.add(jr.get(l_end), jr.JInt(1))])]), l_width) False -> jr.JBool(False) }) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.call(l_text, "charAt_1", [jr.get(l_end)]), jr.JChar(32))) {
                    True -> {
                    jr.set(l_space, jr.as_i(jr.get(l_end)))
                    Nil
                }
                    False -> Nil
                }
                jr.incr(fn() { jr.get(l_end) }, fn(jv) { jr.set(l_end, jv) }, 1, True)
                Nil
            })
            case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.get(l_end), jr.call(l_text, "length_0", []))) { True -> jr.ne(jr.call(l_text, "charAt_1", [jr.get(l_end)]), jr.JChar(10)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get(l_space), jr.get(l_first)) False -> jr.JBool(False) }) {
                True -> {
                jr.set(l_end, jr.as_i(jr.get(l_space)))
                Nil
            }
                False -> Nil
            }
            jr.call(jr.get_field(this, "starts"), "add_1", [jr.get(l_first)])
            jr.call(jr.get_field(this, "ends"), "add_1", [jr.get(l_end)])
            jr.set(l_first, jr.as_i(jr.get(l_end)))
            jr.while_simple(fn() { case jr.truth(jr.lt(jr.get(l_first), jr.call(l_text, "length_0", []))) { True -> jr.eq(jr.call(l_text, "charAt_1", [jr.get(l_first)]), jr.JChar(32)) False -> jr.JBool(False) } }, fn() {
                jr.incr(fn() { jr.get(l_first) }, fn(jv) { jr.set(l_first, jv) }, 1, True)
                Nil
            })
            case jr.truth(case jr.truth(jr.lt(jr.get(l_first), jr.call(l_text, "length_0", []))) { True -> jr.eq(jr.call(l_text, "charAt_1", [jr.get(l_first)]), jr.JChar(10)) False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get(l_first) }, fn(jv) { jr.set(l_first, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        })
    jr.JNull
}

fn c1_m77__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "open"))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "lines"), "isEmpty_0", []) }) { True -> jr.JBool(True) False -> jr.le(l_width, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_line = jr.call(jr.get_field(this, "lines"), "get_1", [jr.get_field(this, "current")])
            let l_previous = jr.call(l_graphics, "getFont_0", [])
            let l_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            let l_sx = jr.as_d(jr.div(jr.to_d(l_width), jr.to_d(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "WIDTH")))))
            let l_sy = jr.as_d(jr.div(jr.to_d(l_height), jr.to_d(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "HEIGHT")))))
            let l_has_portrait = case jr.truth(case jr.truth(jr.get_field(this, "portrait")) { True -> jr.not(jr.call(jr.get_field(l_line, "portrait"), "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "FULL_LEFT")), jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BODY_LEFT"))) False -> jr.JBool(False) }
            let l_left = jr.as_i(case jr.truth(l_has_portrait) { True -> jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BODY_LEFT")) False -> jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "FULL_LEFT")) })
            let l_text_width = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.mul(jr.to_d(jr.sub(jr.add(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BODY_WIDTH")), jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BODY_LEFT"))), l_left)), l_sx))]))
            let l_top = jr.as_i(jr.add(l_y, jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "BODY_TOP"))), l_sy))))
            let l_accent = jr.as_i(case jr.truth(jr.gt(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "WIDTH")), jr.JInt(800))) { True -> jr.JInt(jr.wrap_i(0x296451)) False -> jr.JInt(jr.wrap_i(0x246181)) })
            jr.try_catch(fn() {
            let l_normal = jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.call_static("Math", "max_2", [jr.JInt(10), jr.div(l_height, jr.JInt(11))])])
            let l_bold = jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.call_static("Math", "max_2", [jr.JInt(10), jr.div(l_height, jr.JInt(11))])])
            case jr.truth(jr.get_field(this, "layoutDirty")) {
                True -> {
                jr.call(this, "layoutBodyText_3", [jr.get_field(l_line, "body"), l_normal, l_text_width])
                let l_widths = jr.new_array("I", 1, [jr.call(jr.get_field(this, "labels"), "size_0", [])])
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_widths)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.aset(l_widths, jr.get(l_i), jr.as_i(jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.to_d(jr.call(l_bold, "stringWidth_1", [jr.call(jr.get_field(this, "labels"), "get_1", [jr.get(l_i)])])), l_sx)]))))
                    Nil
                })
                    Nil
                }
                jr.call(this, "choiceBounds_2", [jr.to_i(jr.div(jr.to_d(l_y), l_sy)), l_widths])
                jr.set_field(this, "layoutDirty", jr.JBool(False))
                Nil
            }
                False -> Nil
            }
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, jr.add(l_y, jr.div(l_height, jr.JInt(8))), l_width, jr.div(jr.mul(l_height, jr.JInt(7)), jr.JInt(8)), l_accent])
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.JInt(4)), jr.add(jr.add(l_y, jr.div(l_height, jr.JInt(8))), jr.JInt(4)), jr.sub(l_width, jr.JInt(8)), jr.sub(jr.div(jr.mul(l_height, jr.JInt(7)), jr.JInt(8)), jr.JInt(8)), jr.JInt(jr.wrap_i(0x162338))])
            jr.call(l_graphics, "setFont_1", [l_bold])
            case jr.truth(jr.not(jr.call(jr.get_field(l_line, "speaker"), "isEmpty_0", []))) {
                True -> {
                let l_plate = jr.as_i(jr.call_static("Math", "min_2", [jr.div(jr.mul(l_width, jr.JInt(4)), jr.JInt(5)), jr.call_static("Math", "max_2", [jr.div(l_width, jr.JInt(4)), jr.add(jr.call(l_bold, "stringWidth_1", [jr.get_field(l_line, "speaker")]), jr.JInt(40))])]))
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.div(l_width, jr.JInt(16))), l_y, l_plate, jr.div(l_height, jr.JInt(4)), l_accent])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_line, "speaker"), jr.add(jr.add(l_x, jr.div(l_width, jr.JInt(16))), jr.div(l_plate, jr.JInt(2))), jr.add(l_y, jr.div(l_height, jr.JInt(8)))])
                Nil
            }
                False -> Nil
            }
            case jr.truth(l_has_portrait) {
                True -> {
                let l_inset = jr.as_i(jr.add(l_x, jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "FULL_LEFT"))), l_sx))))
                let l_size = jr.as_i(jr.sub(jr.to_i(jr.mul(jr.to_d(jr.sub(l_left, jr.aget(jr.get_field(this, "style"), jr.get_static("GDDialogueBox", "FULL_LEFT")))), l_sx)), jr.JInt(14)))
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_inset, l_top, l_size, l_size, l_accent])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_line, "portrait"), jr.add(l_inset, jr.div(l_size, jr.JInt(2))), jr.add(l_top, jr.div(l_size, jr.JInt(2)))])
                Nil
            }
                False -> Nil
            }
            jr.call(l_graphics, "setFont_1", [l_normal])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "starts"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_start = jr.as_i(jr.to_i(jr.call(jr.get_field(this, "starts"), "get_1", [jr.get(l_i)])))
                let l_end = jr.as_i(jr.call_static("Math", "min_2", [jr.call(jr.get_field(this, "ends"), "get_1", [jr.get(l_i)]), jr.to_i(jr.get_field(this, "revealed"))]))
                case jr.truth(jr.le(l_end, l_start)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.call(jr.get_field(l_line, "body"), "substring_2", [l_start, l_end]), jr.add(l_x, jr.to_i(jr.mul(jr.to_d(l_left), l_sx))), jr.add(jr.add(l_top, jr.mul(jr.get(l_i), jr.call(l_normal, "getHeight_0", []))), jr.div(jr.call(l_normal, "getHeight_0", []), jr.JInt(2))), jr.JInt(jr.wrap_i(0xffffff))])
                Nil
            })
                Nil
            }
            case jr.truth(jr.call(this, "waiting_0", [])) {
                True -> {
                jr.call(l_graphics, "setFont_1", [l_bold])
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "ids"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_start = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
                    let l_bx = jr.as_i(jr.add(l_x, jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "bounds"), l_start)), l_sx))))
                    let l_by = jr.as_i(jr.add(l_y, jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(1)))), l_sy))))
                    let l_w = jr.as_i(jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(2)))), l_sx)))
                    let l_h = jr.as_i(jr.to_i(jr.mul(jr.to_d(jr.aget(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(3)))), l_sy)))
                    jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_bx, l_by, l_w, l_h, case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "focused"))) { True -> jr.JInt(jr.wrap_i(0x8c5b26)) False -> l_accent }])
                    jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.call(jr.get_field(this, "labels"), "get_1", [jr.get(l_i)]), jr.add(l_bx, jr.div(l_w, jr.JInt(2))), jr.add(l_by, jr.div(l_h, jr.JInt(2)))])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> case jr.truth(jr.not(jr.call(this, "typing_0", []))) {
                True -> {
                jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.JStr(">"), jr.sub(jr.add(l_x, l_width), jr.JInt(46)), jr.sub(jr.add(l_y, l_height), jr.JInt(34)), jr.JInt(jr.wrap_i(0xffdc84))])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        }, [], fn() {
            jr.call(l_graphics, "setFont_1", [l_previous])
            jr.call(l_graphics, "setColor_1", [l_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit37(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_speed, l_open_on_add, l_anywhere, l_pause, l_escape, l_portrait, l_close_at_end, l_controls, l_width_mode, l_spacing, l_style] = jargs
    let l_speed = jr.as_d(l_speed)
    let l_spacing = jr.as_i(l_spacing)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "initialSpeed", jr.as_d(l_speed))
        jr.set_field(this, "openOnAdd", l_open_on_add)
        jr.set_field(this, "anywhere", l_anywhere)
        jr.set_field(this, "initialPause", l_pause)
        jr.set_field(this, "escape", l_escape)
        jr.set_field(this, "initialPortrait", l_portrait)
        jr.set_field(this, "closeAtEnd", l_close_at_end)
        jr.set_field(this, "controls", l_controls)
        jr.set_field(this, "widthMode", l_width_mode)
        jr.set_field(this, "spacing", jr.as_i(l_spacing))
        jr.set_field(this, "style", l_style)
        jr.call(this, "reset_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDDialogueBox",
        "org.allbinary.game.canvas.GDDialogueBox",
        "Object",
        [],
        False,
        [#("lines", jr.JNull), #("ids", jr.JNull), #("labels", jr.JNull), #("starts", jr.JNull), #("ends", jr.JNull), #("initialSpeed", jr.JDouble(0.0)), #("openOnAdd", jr.JBool(False)), #("anywhere", jr.JBool(False)), #("initialPause", jr.JBool(False)), #("escape", jr.JBool(False)), #("initialPortrait", jr.JBool(False)), #("closeAtEnd", jr.JBool(False)), #("controls", jr.JBool(False)), #("widthMode", jr.JNull), #("spacing", jr.JInt(0)), #("style", jr.JNull), #("bounds", jr.JNull), #("current", jr.JInt(0)), #("focused", jr.JInt(0)), #("speed", jr.JDouble(0.0)), #("revealed", jr.JDouble(0.0)), #("priorScale", jr.JDouble(0.0)), #("open", jr.JBool(False)), #("pause", jr.JBool(False)), #("portrait", jr.JBool(False)), #("pendingClose", jr.JBool(False)), #("layoutDirty", jr.JBool(False)), #("picked", jr.JNull), #("inputFrame", jr.JLong(0)), #("openedFrame", jr.JLong(0)), #("pickedFrame", jr.JLong(0)), #("advancedFrame", jr.JLong(0)), #("typedFrame", jr.JLong(0)), #("finishedFrame", jr.JLong(0))],
        [#("EMPTY", jr.JNull), #("WIDTH", jr.as_i(jr.JInt(0))), #("HEIGHT", jr.as_i(jr.JInt(1))), #("BODY_LEFT", jr.as_i(jr.JInt(2))), #("BODY_TOP", jr.as_i(jr.JInt(3))), #("BODY_WIDTH", jr.as_i(jr.JInt(4))), #("FULL_LEFT", jr.as_i(jr.JInt(5))), #("BUTTON_WIDTH", jr.as_i(jr.JInt(6))), #("BUTTON_HEIGHT", jr.as_i(jr.JInt(7))), #("SIDE_MARGIN", jr.as_i(jr.JInt(8))), #("MINIMUM_WIDTH", jr.as_i(jr.JInt(9))), #("GAP", jr.as_i(jr.JInt(10)))],
        [
            jr.Method("reset_0", [], False, c1_m38__reset), 
            jr.Method("clear_0", [], False, c1_m39__clear), 
            jr.Method("setPause_2", ["GDInstructionState", "boolean"], False, c1_m40__setpause), 
            jr.Method("setPortrait_1", ["boolean"], False, c1_m41__setportrait), 
            jr.Method("setSpeed_1", ["double"], False, c1_m42__setspeed), 
            jr.Method("open_1", ["GDInstructionState"], False, c1_m43__open), 
            jr.Method("close_1", ["GDInstructionState"], False, c1_m44__close), 
            jr.Method("addLine_5", ["GDInstructionState", "String", "String", "String", "boolean"], False, c1_m45__addline), 
            jr.Method("addChoice_2", ["String", "String"], False, c1_m46__addchoice), 
            jr.Method("loadLine_0", [], False, c1_m47__loadline), 
            jr.Method("skip_0", [], False, c1_m48__skip), 
            jr.Method("typing_0", [], False, c1_m49__typing), 
            jr.Method("waiting_0", [], False, c1_m50__waiting), 
            jr.Method("isOpen_0", [], False, c1_m51__isopen), 
            jr.Method("finished_1", ["long"], False, c1_m52__finished), 
            jr.Method("advanced_1", ["long"], False, c1_m53__advanced), 
            jr.Method("typed_1", ["long"], False, c1_m54__typed), 
            jr.Method("chose_1", ["long"], False, c1_m55__chose), 
            jr.Method("picked_1", ["long"], False, c1_m56__picked), 
            jr.Method("focusedChoice_0", [], False, c1_m57__focusedchoice), 
            jr.Method("speaker_0", [], False, c1_m58__speaker), 
            jr.Method("portrait_0", [], False, c1_m59__portrait), 
            jr.Method("lineIndex_0", [], False, c1_m60__lineindex), 
            jr.Method("lineCount_0", [], False, c1_m61__linecount), 
            jr.Method("advance_1", ["GDInstructionState"], False, c1_m62__advance), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m63__input), 
            jr.Method("choiceBounds_2", ["int", "intArr"], False, c1_m75__choicebounds), 
            jr.Method("layoutBodyText_3", ["String", "MidpFont", "int"], False, c1_m76__layoutbodytext), 
            jr.Method("paint_5", ["Graphics", "int", "int", "int", "int"], False, c1_m77__paint), 
            jr.Method("jinit_11", ["double", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "boolean", "String", "int", "intArr"], False, c1_jinit37)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDDialogueBox$Line

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_speaker, l_body, l_portrait] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "speaker", l_speaker)
            jr.set_field(this, "body", l_body)
            jr.set_field(this, "portrait", l_portrait)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDDialogueBox$Line",
        "org.allbinary.game.canvas.GDDialogueBox$Line",
        "Object",
        [],
        False,
        [#("speaker", jr.JNull), #("body", jr.JNull), #("portrait", jr.JNull)],
        [],
        [
            jr.Method("jinit_3", ["String", "String", "String"], False, c2_jinit4)],
        c2_jfields,
        c2_jclinit,
    )
}

