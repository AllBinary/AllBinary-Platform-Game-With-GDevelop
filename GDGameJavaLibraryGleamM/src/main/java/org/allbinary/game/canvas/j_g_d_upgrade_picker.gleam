// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDUpgradePicker

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cards", jr.new("ArrayList", []))
    jr.set_field(this, "lastFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "pickedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "rerollFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "picked", jr.JStr(""))
    jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "previousScale", jr.as_d(jr.JDouble(1.0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDUpgradePicker", "EMPTY", jr.new("GDUpgradePicker", [jr.JStr(""), jr.JStr(""), jr.JStr(""), jr.JInt(0), jr.JInt(0), jr.JBool(False), jr.JBool(False), jr.JBool(False)]))
    jr.JNull
}

fn c1_m25__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(this, "clear_0", [])
        jr.set_field(this, "title", jr.get_field(this, "originalTitle"))
        jr.set_field(this, "subtitle", jr.get_field(this, "originalSubtitle"))
        jr.set_field(this, "rerollText", jr.get_field(this, "originalRerollText"))
        jr.set_field(this, "rerolls", jr.as_i(jr.get_field(this, "originalCount")))
        jr.set_field(this, "opened", jr.JBool(False))
        jr.set_field(this, "lastFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "pickedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "rerollFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "picked", jr.JStr(""))
    jr.JNull
}

fn c1_m26__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "cards"), "clear_0", [])
        jr.set_field(this, "focused", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m27__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_title, l_description, l_icon, l_rarity, l_badge, l_stat] = jargs
        jr.call(jr.get_field(this, "cards"), "add_1", [jr.new("GDUpgradePicker$Card", [l_id, l_title, l_description, l_icon, l_rarity, l_badge, l_stat])])
    jr.JNull
}

fn c1_m28__count(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "cards"), "size_0", []))
}

fn c1_m29__isopen(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "opened")
}

fn c1_m30__rerolled(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "rerollFrame"), l_frame)
}

fn c1_m31__waspicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "pickedFrame"), l_frame)
}

fn c1_m32__picked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame, l_id] = jargs
    let l_frame = jr.as_j(l_frame)
    case jr.truth(jr.call(this, "wasPicked_1", [l_frame])) { True -> jr.call(jr.get_field(this, "picked"), "equals_1", [l_id]) False -> jr.JBool(False) }
}

fn c1_m33__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
        case jr.truth(case jr.truth(jr.not(jr.get_field(this, "opened"))) { True -> jr.get_field(this, "pause") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "previousScale", jr.as_d(jr.get_field(l_state, "timeScale")))
            jr.set_field(l_state, "timeScale", jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "opened", jr.JBool(True))
        jr.set_field(this, "lastFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
        jr.set_field(this, "focused", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_m34__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state] = jargs
        case jr.truth(case jr.truth(jr.get_field(this, "opened")) { True -> jr.get_field(this, "pause") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(l_state, "timeScale", jr.as_d(jr.get_field(this, "previousScale")))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "opened", jr.JBool(False))
    jr.JNull
}

fn c1_m35__layout(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            let l_count = jr.as_i(jr.call(jr.get_field(this, "cards"), "size_0", []))
            let l_length = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.add(l_count, jr.JInt(1)))))
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.alen(jr.get_field(this, "bounds")), l_length)) { True -> jr.eq(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)), l_width) False -> jr.JBool(False) }) { True -> jr.eq(jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)), l_height) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "bounds", jr.new_array("I", 1, [l_length]))
            jr.aset(jr.get_field(this, "bounds"), jr.JInt(0), jr.as_i(l_width))
            jr.aset(jr.get_field(this, "bounds"), jr.JInt(1), jr.as_i(l_height))
            let l_gap = jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "spacing"), jr.div(l_width, jr.mul(jr.JInt(3), jr.add(l_count, jr.JInt(1))))]))
            let l_card_width = jr.as_i(jr.div(jr.sub(l_width, jr.mul(jr.add(l_count, jr.JInt(1)), l_gap)), jr.call_static("Math", "max_2", [jr.JInt(1), l_count])))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_count) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_start = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
            jr.aset(jr.get_field(this, "bounds"), l_start, jr.as_i(jr.add(l_gap, jr.mul(jr.get(l_i), jr.add(l_card_width, l_gap)))))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(1)), jr.as_i(jr.div(l_height, jr.JInt(5))))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(2)), jr.as_i(l_card_width))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_start, jr.JInt(3)), jr.as_i(jr.div(jr.mul(l_height, jr.JInt(3)), jr.JInt(5))))
            Nil
        })
            Nil
        }
            jr.aset(jr.get_field(this, "bounds"), jr.sub(l_length, jr.JInt(4)), jr.as_i(jr.div(l_width, jr.JInt(3))))
            jr.aset(jr.get_field(this, "bounds"), jr.sub(l_length, jr.JInt(3)), jr.as_i(jr.div(jr.mul(l_height, jr.JInt(5)), jr.JInt(6))))
            jr.aset(jr.get_field(this, "bounds"), jr.sub(l_length, jr.JInt(2)), jr.as_i(jr.div(l_width, jr.JInt(3))))
            jr.aset(jr.get_field(this, "bounds"), jr.sub(l_length, jr.JInt(1)), jr.as_i(jr.div(l_height, jr.JInt(8))))
        jr.JNull
    })
}

fn c1_m36__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "opened"))) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "lastFrame"), l_frame) }) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "cards"), "isEmpty_0", []) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_layer, "isVisible_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "lastFrame", jr.as_j(l_frame))
            jr.call(this, "layout_2", [jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.get_field(jr.get_field(l_layer, "gdObject"), "height")])
            let l_hit = jr.as_i(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]))
            let l_count = jr.as_i(jr.call(jr.get_field(this, "cards"), "size_0", []))
            case jr.truth(case jr.truth(jr.get_field(this, "escape")) { True -> jr.call(l_state, "justPressed_1", [jr.JStr("Escape")]) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "close_1", [l_state])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_selection = jr.cell(jr.as_i(l_hit))
            case jr.truth(jr.lt(jr.get(l_selection), jr.JInt(0))) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call_static("Math", "min_2", [jr.JInt(4), l_count])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.call(l_state, "justPressed_1", [jr.concat(jr.JStr("Num"), jr.add(jr.get(l_i), jr.JInt(1)))])) {
                    True -> {
                    jr.set(l_selection, jr.as_i(jr.get(l_i)))
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "rerolls"), jr.JInt(0))) { True -> case jr.truth(jr.eq(l_hit, l_count)) { True -> jr.JBool(True) False -> case jr.truth(jr.lt(jr.get(l_selection), jr.JInt(0))) { True -> jr.call(l_state, "justPressed_1", [jr.JStr("r")]) False -> jr.JBool(False) } } False -> jr.JBool(False) }) {
            True -> {
            jr.incr(fn() { jr.get_field(this, "rerolls") }, fn(jv) { jr.set_field(this, "rerolls", jv) }, -1, True)
            jr.set_field(this, "rerollFrame", jr.as_j(l_frame))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.lt(jr.get(l_selection), jr.JInt(0))) {
            True -> {
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Right")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("d")]) }) {
                True -> {
                jr.set_field(this, "focused", jr.as_i(jr.rem(jr.add(jr.get_field(this, "focused"), jr.JInt(1)), l_count)))
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Left")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("a")]) }) {
                True -> {
                jr.set_field(this, "focused", jr.as_i(jr.rem(jr.sub(jr.add(jr.get_field(this, "focused"), l_count), jr.JInt(1)), l_count)))
                Nil
            }
                False -> Nil
            }
            }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Space")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Return")]) }) {
                True -> {
                jr.set(l_selection, jr.as_i(jr.get_field(this, "focused")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ge(jr.get(l_selection), jr.JInt(0))) { True -> jr.lt(jr.get(l_selection), l_count) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "picked", jr.get_field(jr.call(jr.get_field(this, "cards"), "get_1", [jr.get(l_selection)]), "id"))
            jr.set_field(this, "pickedFrame", jr.as_j(l_frame))
            jr.call(this, "close_1", [l_state])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m37__description(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_text, l_center, l_y, l_width] = jargs
    let l_center = jr.as_i(l_center)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
        let l_font = jr.call(l_graphics, "getFont_0", [])
        let l_start = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { case jr.truth(jr.lt(jr.get(l_row), jr.JInt(3))) { True -> jr.lt(jr.get(l_start), jr.call(l_text, "length_0", [])) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            let l_end = jr.cell(jr.as_i(jr.call(l_text, "length_0", [])))
            jr.while_simple(fn() { case jr.truth(jr.gt(jr.get(l_end), jr.add(jr.get(l_start), jr.JInt(1)))) { True -> jr.gt(jr.call(l_font, "stringWidth_1", [jr.call(l_text, "substring_2", [jr.get(l_start), jr.get(l_end)])]), l_width) False -> jr.JBool(False) } }, fn() {
                jr.incr(fn() { jr.get(l_end) }, fn(jv) { jr.set(l_end, jv) }, -1, True)
                Nil
            })
            case jr.truth(jr.lt(jr.get(l_end), jr.call(l_text, "length_0", []))) {
                True -> {
                let l_space = jr.as_i(jr.call(l_text, "lastIndexOf_2", [jr.JChar(32), jr.get(l_end)]))
                case jr.truth(jr.gt(l_space, jr.get(l_start))) {
                    True -> {
                    jr.set(l_end, jr.as_i(l_space))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.call(l_text, "substring_2", [jr.get(l_start), jr.get(l_end)]), l_center, jr.add(l_y, jr.mul(jr.get(l_row), jr.call(l_font, "getHeight_0", [])))])
            jr.set(l_start, jr.as_i(jr.get(l_end)))
            jr.while_simple(fn() { case jr.truth(jr.lt(jr.get(l_start), jr.call(l_text, "length_0", []))) { True -> jr.eq(jr.call(l_text, "charAt_1", [jr.get(l_start)]), jr.JChar(32)) False -> jr.JBool(False) } }, fn() {
                jr.incr(fn() { jr.get(l_start) }, fn(jv) { jr.set(l_start, jv) }, 1, True)
                Nil
            })
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m38__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "opened"))) { True -> jr.JBool(True) False -> jr.le(l_width, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "layout_2", [l_width, l_height])
            let l_font = jr.call(l_graphics, "getFont_0", [])
            let l_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            jr.try_catch(fn() {
            case jr.truth(jr.get_field(this, "darken")) {
                True -> {
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, l_y, l_width, l_height, jr.JInt(jr.wrap_i(0x141a30))])
                Nil
            }
                False -> Nil
            }
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.call_static("Math", "max_2", [jr.JInt(12), jr.div(l_height, jr.JInt(16))])])])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "title"), jr.add(l_x, jr.div(l_width, jr.JInt(2))), jr.add(l_y, jr.div(l_height, jr.JInt(15)))])
            let l_regular = jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.call_static("Math", "max_2", [jr.JInt(10), jr.div(l_height, jr.JInt(30))])])
            jr.call(l_graphics, "setFont_1", [l_regular])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "subtitle"), jr.add(l_x, jr.div(l_width, jr.JInt(2))), jr.add(l_y, jr.div(l_height, jr.JInt(7)))])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "cards"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_card = jr.call(jr.get_field(this, "cards"), "get_1", [jr.get(l_i)])
                let l_offset = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
                let l_left = jr.as_i(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), l_offset)))
                let l_top = jr.as_i(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.add(l_offset, jr.JInt(1)))))
                let l_w = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_offset, jr.JInt(2))))
                let l_h = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_offset, jr.JInt(3))))
                let l_center = jr.as_i(jr.add(l_left, jr.div(l_w, jr.JInt(2))))
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, l_top, l_w, l_h, case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "focused"))) { True -> jr.JInt(jr.wrap_i(0xffffff)) False -> jr.call(l_card, "color_0", []) }])
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_left, jr.JInt(4)), jr.add(l_top, jr.JInt(4)), jr.sub(l_w, jr.JInt(8)), jr.sub(l_h, jr.JInt(8)), case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "focused"))) { True -> jr.JInt(jr.wrap_i(0x394575)) False -> jr.JInt(jr.wrap_i(0x283253)) }])
                jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.concat(jr.concat(jr.add(jr.get(l_i), jr.JInt(1)), jr.JStr("  ")), jr.get_field(l_card, "rarity")), jr.add(l_left, jr.JInt(14)), jr.add(l_top, jr.div(l_h, jr.JInt(10))), jr.call(l_card, "color_0", [])])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_card, "badge"), l_center, jr.add(l_top, jr.div(l_h, jr.JInt(4)))])
                jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.call_static("Math", "max_2", [jr.JInt(11), jr.call_static("Math", "min_2", [jr.div(l_w, jr.JInt(10)), jr.div(l_h, jr.JInt(13))])])])])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_card, "title"), l_center, jr.add(l_top, jr.div(jr.mul(l_h, jr.JInt(2)), jr.JInt(5)))])
                jr.call(l_graphics, "setFont_1", [l_regular])
                jr.call_static("GDUpgradePicker", "description_5", [l_graphics, jr.get_field(l_card, "description"), l_center, jr.add(l_top, jr.div(jr.mul(l_h, jr.JInt(11)), jr.JInt(20))), jr.sub(l_w, jr.JInt(26))])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(l_card, "stat"), l_center, jr.add(l_top, jr.div(jr.mul(l_h, jr.JInt(7)), jr.JInt(8)))])
                Nil
            })
                Nil
            }
            let l_button = jr.as_i(jr.sub(jr.alen(jr.get_field(this, "bounds")), jr.JInt(4)))
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), l_button)), jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.add(l_button, jr.JInt(1)))), jr.aget(jr.get_field(this, "bounds"), jr.add(l_button, jr.JInt(2))), jr.aget(jr.get_field(this, "bounds"), jr.add(l_button, jr.JInt(3))), case jr.truth(jr.gt(jr.get_field(this, "rerolls"), jr.JInt(0))) { True -> jr.JInt(jr.wrap_i(0x395d90)) False -> jr.JInt(jr.wrap_i(0x3e4353)) }])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.concat(jr.concat(jr.concat(jr.get_field(this, "rerollText"), jr.JStr(" (")), jr.get_field(this, "rerolls")), jr.JStr(")")), jr.add(l_x, jr.div(l_width, jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.add(l_button, jr.JInt(1)))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.add(l_button, jr.JInt(3))), jr.JInt(2)))])
            Nil
        }, [], fn() {
            jr.call(l_graphics, "setFont_1", [l_font])
            jr.call(l_graphics, "setColor_1", [l_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit24(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_subtitle, l_reroll_text, l_rerolls, l_spacing, l_pause, l_darken, l_escape] = jargs
    let l_rerolls = jr.as_i(l_rerolls)
    let l_spacing = jr.as_i(l_spacing)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "originalTitle", l_title)
        jr.set_field(this, "originalSubtitle", l_subtitle)
        jr.set_field(this, "originalRerollText", l_reroll_text)
        jr.set_field(this, "originalCount", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_rerolls])))
        jr.set_field(this, "spacing", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_spacing])))
        jr.set_field(this, "pause", l_pause)
        jr.set_field(this, "darken", l_darken)
        jr.set_field(this, "escape", l_escape)
        jr.call(this, "reset_0", [])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDUpgradePicker",
        "org.allbinary.game.canvas.GDUpgradePicker",
        "Object",
        [],
        False,
        [#("cards", jr.JNull), #("originalTitle", jr.JNull), #("originalSubtitle", jr.JNull), #("originalRerollText", jr.JNull), #("originalCount", jr.JInt(0)), #("spacing", jr.JInt(0)), #("pause", jr.JBool(False)), #("darken", jr.JBool(False)), #("escape", jr.JBool(False)), #("lastFrame", jr.JLong(0)), #("pickedFrame", jr.JLong(0)), #("rerollFrame", jr.JLong(0)), #("picked", jr.JNull), #("focused", jr.JInt(0)), #("bounds", jr.JNull), #("opened", jr.JBool(False)), #("previousScale", jr.JDouble(0.0)), #("title", jr.JNull), #("subtitle", jr.JNull), #("rerollText", jr.JNull), #("rerolls", jr.JInt(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("reset_0", [], False, c1_m25__reset), 
            jr.Method("clear_0", [], False, c1_m26__clear), 
            jr.Method("add_7", ["String", "String", "String", "String", "String", "String", "String"], False, c1_m27__add), 
            jr.Method("count_0", [], False, c1_m28__count), 
            jr.Method("isOpen_0", [], False, c1_m29__isopen), 
            jr.Method("rerolled_1", ["long"], False, c1_m30__rerolled), 
            jr.Method("wasPicked_1", ["long"], False, c1_m31__waspicked), 
            jr.Method("picked_2", ["long", "String"], False, c1_m32__picked), 
            jr.Method("open_1", ["GDInstructionState"], False, c1_m33__open), 
            jr.Method("close_1", ["GDInstructionState"], False, c1_m34__close), 
            jr.Method("layout_2", ["int", "int"], False, c1_m35__layout), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m36__input), 
            jr.Method("description_5", ["Graphics", "String", "int", "int", "int"], True, c1_m37__description), 
            jr.Method("paint_5", ["Graphics", "int", "int", "int", "int"], False, c1_m38__paint), 
            jr.Method("jinit_8", ["String", "String", "String", "int", "int", "boolean", "boolean", "boolean"], False, c1_jinit24)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDUpgradePicker$Card

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m9__color(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                case jr.truth(jr.call(jr.JStr("Legendary"), "equalsIgnoreCase_1", [jr.get_field(this, "rarity")])) {
                True -> {
                jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0xffbd42))))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("Epic"), "equalsIgnoreCase_1", [jr.get_field(this, "rarity")])) {
                True -> {
                jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0xc48aff))))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("Rare"), "equalsIgnoreCase_1", [jr.get_field(this, "rarity")])) {
                True -> {
                jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0x61c9ff))))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0x7be3b2))))
        jr.JNull
    })
}

fn c2_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_title, l_description, l_icon, l_rarity, l_badge, l_stat] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "id", l_id)
            jr.set_field(this, "title", l_title)
            jr.set_field(this, "description", l_description)
            jr.set_field(this, "icon", l_icon)
            jr.set_field(this, "rarity", l_rarity)
            jr.set_field(this, "badge", l_badge)
            jr.set_field(this, "stat", l_stat)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDUpgradePicker$Card",
        "org.allbinary.game.canvas.GDUpgradePicker$Card",
        "Object",
        [],
        False,
        [#("id", jr.JNull), #("title", jr.JNull), #("description", jr.JNull), #("icon", jr.JNull), #("rarity", jr.JNull), #("badge", jr.JNull), #("stat", jr.JNull)],
        [],
        [
            jr.Method("color_0", [], False, c2_m9__color), 
            jr.Method("jinit_7", ["String", "String", "String", "String", "String", "String", "String"], False, c2_jinit8)],
        c2_jfields,
        c2_jclinit,
    )
}

