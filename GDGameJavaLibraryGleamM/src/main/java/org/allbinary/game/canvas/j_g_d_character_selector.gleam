// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDCharacterSelector

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cards", jr.new("ArrayList", []))
    jr.set_field(this, "selected", jr.JStr(""))
    jr.set_field(this, "lockedChoice", jr.JStr(""))
    jr.set_field(this, "selectedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "lockedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "inputFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDCharacterSelector", "EMPTY", jr.new("GDCharacterSelector", [jr.new_array("L", 1, [jr.JInt(0)]), jr.new_array("I", 1, [jr.JInt(0)]), jr.new_array("L", 2, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m14__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "cards"), "clear_0", [])
        jr.set_field(this, "focused", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "selected", jr.JStr(""))
        jr.set_field(this, "lockedChoice", jr.JStr(""))
        jr.set_field(this, "selectedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "lockedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "inputFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_m15__find(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "cards"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.call(l_id, "equals_1", [jr.get_field(jr.call(jr.get_field(this, "cards"), "get_1", [jr.get(l_index)]), "id")])) {
                True -> {
                jr.ret(jr.as_i(jr.get(l_index)))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_i(jr.JInt(-1)))
        jr.JNull
    })
}

fn c1_m16__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_card] = jargs
        jr.for_each("", jr.get_field(this, "animations"), fn(l_frames) { {
            case jr.truth(case jr.truth(jr.gt(jr.alen(l_frames), jr.JInt(1))) { True -> jr.call(jr.aget(l_frames, jr.JInt(0)), "equals_1", [jr.get_field(l_card, "animation")]) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(l_card, "images", jr.new_array("L", 1, [jr.sub(jr.alen(l_frames), jr.JInt(1))]))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(1)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_frames)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(l_card, "images"), jr.sub(jr.get(l_i), jr.JInt(1)), jr.aget(jr.call(l_state, "worldImage_1", [jr.aget(l_frames, jr.get(l_i))]), jr.JInt(0)))
                    Nil
                })
                    Nil
                }
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        let l_index = jr.as_i(jr.call(this, "find_1", [jr.get_field(l_card, "id")]))
        case jr.truth(jr.lt(l_index, jr.JInt(0))) {
            True -> {
            jr.call(jr.get_field(this, "cards"), "add_1", [l_card])
            Nil
        }
            False -> {
            jr.call(jr.get_field(this, "cards"), "set_2", [l_index, l_card])
            Nil
        }
        }
    jr.JNull
}

fn c1_m17__confirm(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_card, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
        case jr.truth(jr.get_field(l_card, "locked")) {
            True -> {
            jr.set_field(this, "lockedChoice", jr.get_field(l_card, "id"))
            jr.set_field(this, "lockedFrame", jr.as_j(l_frame))
            Nil
        }
            False -> {
            jr.set_field(this, "selected", jr.get_field(l_card, "id"))
            jr.set_field(this, "selectedFrame", jr.as_j(l_frame))
            Nil
        }
        }
    jr.JNull
}

fn c1_m18__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "inputFrame"), l_frame)) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "cards"), "isEmpty_0", []) }) { True -> jr.JBool(True) False -> jr.not(jr.call(l_layer, "isVisible_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "inputFrame", jr.as_j(l_frame))
            let l_hit = jr.as_i(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]))
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_hit, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Left")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("a")]) }) {
            True -> {
            jr.set_field(this, "focused", jr.as_i(jr.rem(jr.sub(jr.add(jr.get_field(this, "focused"), jr.call(jr.get_field(this, "cards"), "size_0", [])), jr.JInt(1)), jr.call(jr.get_field(this, "cards"), "size_0", []))))
            Nil
        }
            False -> case jr.truth(case jr.truth(case jr.truth(jr.eq(l_hit, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Right")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("d")]) }) {
            True -> {
            jr.set_field(this, "focused", jr.as_i(jr.rem(jr.add(jr.get_field(this, "focused"), jr.JInt(1)), jr.call(jr.get_field(this, "cards"), "size_0", []))))
            Nil
        }
            False -> Nil
        }
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_hit, jr.JInt(2))) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Return")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Space")]) }) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("NumpadReturn")]) }) {
            True -> {
            jr.call(this, "confirm_2", [jr.call(jr.get_field(this, "cards"), "get_1", [jr.get_field(this, "focused")]), l_frame])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m19__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data, l_layer, l_operation] = jargs
    jr.method(fn() {
            let l_frame = jr.as_j(jr.call(jr.get_field(l_data, "state"), "frameIndex_0", []))
            case jr.truth(case jr.truth(jr.call(jr.JStr("WasItemSelected"), "equals_1", [l_operation])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("WasLockedItemChosen"), "equals_1", [l_operation]) }) {
            True -> {
            jr.call(this, "input_2", [jr.get_field(l_data, "state"), l_layer])
            jr.ret(case jr.truth(jr.call(jr.JStr("WasItemSelected"), "equals_1", [l_operation])) { True -> jr.eq(jr.get_field(this, "selectedFrame"), l_frame) False -> jr.eq(jr.get_field(this, "lockedFrame"), l_frame) })
            Nil
        }
            False -> Nil
        }
            let l_id = jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(1)])])
            case jr.truth(jr.call(jr.JStr("AddItem"), "equals_1", [l_operation])) {
            True -> {
            jr.call(this, "add_2", [jr.get_field(l_data, "state"), jr.new("GDCharacterSelector$Card", [l_id, jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]), jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(3)])]), jr.call(l_data, "text_1", [jr.call(l_data, "p_1", [jr.JInt(4)])])])])
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            let l_index = jr.as_i(jr.call(this, "find_1", [l_id]))
            case jr.truth(jr.lt(l_index, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            let l_card = jr.call(jr.get_field(this, "cards"), "get_1", [l_index])
            {
        jr.switch(l_operation, [
        #(False, [jr.JStr("SetItemStats")], fn() {
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(l_card, "stats"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(l_card, "stats"), jr.get(l_i), jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(100), jr.to_i(jr.call_static("Math", "round_1", [jr.call(l_data, "n_1", [jr.add(jr.get(l_i), jr.JInt(2))])]))])]))
                    Nil
                })
                    Nil
                }
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("LockItem")], fn() {
                jr.set_field(l_card, "locked", case jr.truth(jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(2)])])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [jr.call(l_data, "p_1", [jr.JInt(2)])]) })
                jr.set_field(l_card, "price", jr.to_i(jr.call(l_data, "n_1", [jr.JInt(3)])))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("SelectItem")], fn() {
                jr.set_field(this, "selected", l_id)
                jr.set_field(this, "focused", jr.as_i(l_index))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("FocusItem")], fn() {
                jr.set_field(this, "focused", jr.as_i(l_index))
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("ChooseItem")], fn() {
                jr.call(this, "confirm_2", [l_card, l_frame])
                jr.brk("")
            Nil
        }),
        #(False, [jr.JStr("IsItemLocked")], fn() {
                jr.ret(jr.get_field(l_card, "locked"))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.JBool(False))
            Nil
        })])
        Nil
        }
            jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c1_m20__selected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "selected")
}

fn c1_m21__lockedchoice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "lockedChoice")
}

fn c1_m22__focused(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.call(jr.get_field(this, "cards"), "isEmpty_0", [])) { True -> jr.JStr("") False -> jr.get_field(jr.call(jr.get_field(this, "cards"), "get_1", [jr.get_field(this, "focused")]), "id") }
}

fn c1_m23__button(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_bounds, l_index, l_x, l_y, l_label] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_start = jr.as_i(jr.add(jr.JInt(2), jr.mul(l_index, jr.JInt(4))))
        let l_left = jr.as_i(jr.add(l_x, jr.aget(l_bounds, l_start)))
        let l_top = jr.as_i(jr.add(l_y, jr.aget(l_bounds, jr.add(l_start, jr.JInt(1)))))
        let l_width = jr.as_i(jr.aget(l_bounds, jr.add(l_start, jr.JInt(2))))
        let l_height = jr.as_i(jr.aget(l_bounds, jr.add(l_start, jr.JInt(3))))
        jr.call_static("GDSettingsDialog", "box_6", [l_g, l_left, l_top, l_width, l_height, jr.JInt(jr.wrap_i(0x3967a0))])
        jr.call_static("GDSettingsDialog", "center_4", [l_g, l_label, jr.add(l_left, jr.div(l_width, jr.JInt(2))), jr.add(l_top, jr.div(l_height, jr.JInt(2)))])
    jr.JNull
}

fn c1_m24__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "cards"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_original = jr.call(l_g, "getFont_0", [])
            let l_color = jr.as_i(jr.call(l_g, "getColor_0", []))
            jr.try_catch(fn() {
            let l_center = jr.as_i(jr.add(l_x, jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)), jr.JInt(2))))
            jr.call_static("GDSettingsDialog", "box_6", [l_g, l_x, l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)), jr.JInt(jr.wrap_i(0x14263e))])
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(32)])])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.aget(jr.get_field(this, "labels"), jr.JInt(0)), l_center, jr.add(l_y, jr.JInt(66))])
            {
                let l_delta = jr.cell(jr.as_i(jr.JInt(-1)))
                jr.for_loop("", fn() { jr.le(jr.get(l_delta), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_delta) }, fn(jv) { jr.set(l_delta, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.ge(jr.call_static("Math", "abs_1", [jr.get(l_delta)]), jr.call(jr.get_field(this, "cards"), "size_0", []))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_card = jr.call(jr.get_field(this, "cards"), "get_1", [jr.call_static("Math", "floorMod_2", [jr.add(jr.get_field(this, "focused"), jr.get(l_delta)), jr.call(jr.get_field(this, "cards"), "size_0", [])])])
                let l_mid = jr.as_i(jr.add(l_center, jr.mul(jr.get(l_delta), jr.JInt(258))))
                let l_top = jr.as_i(jr.add(jr.add(l_y, jr.JInt(128)), jr.mul(jr.JInt(28), jr.call_static("Math", "abs_1", [jr.get(l_delta)]))))
                let l_width = jr.as_i(case jr.truth(jr.eq(jr.get(l_delta), jr.JInt(0))) { True -> jr.JInt(268) False -> jr.JInt(190) })
                let l_height = jr.as_i(case jr.truth(jr.eq(jr.get(l_delta), jr.JInt(0))) { True -> jr.JInt(362) False -> jr.JInt(304) })
                jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.sub(jr.sub(l_mid, jr.div(l_width, jr.JInt(2))), jr.JInt(3)), jr.sub(l_top, jr.JInt(3)), jr.add(l_width, jr.JInt(6)), jr.add(l_height, jr.JInt(6)), case jr.truth(jr.eq(jr.get(l_delta), jr.JInt(0))) { True -> jr.JInt(jr.wrap_i(0xe9c064)) False -> jr.JInt(jr.wrap_i(0x344869)) }])
                jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.sub(l_mid, jr.div(l_width, jr.JInt(2))), l_top, l_width, l_height, jr.JInt(jr.wrap_i(0x223957))])
                case jr.truth(jr.gt(jr.alen(jr.get_field(l_card, "images")), jr.JInt(0))) {
                    True -> {
                    let l_image = jr.aget(jr.get_field(l_card, "images"), jr.to_i(jr.rem(jr.div(jr.call_static("System", "currentTimeMillis_0", []), jr.JLong(120)), jr.to_j(jr.alen(jr.get_field(l_card, "images"))))))
                    let l_size = jr.as_i(case jr.truth(jr.eq(jr.get(l_delta), jr.JInt(0))) { True -> jr.JInt(128) False -> jr.JInt(92) })
                    let l_image_width = jr.as_i(jr.call(jr.call(l_image, "getSource_0", []), "getWidth_0", []))
                    let l_image_height = jr.as_i(jr.call(jr.call(l_image, "getSource_0", []), "getHeight_0", []))
                    let l_largest = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "max_2", [l_image_width, l_image_height])]))
                    let l_w = jr.as_i(jr.div(jr.mul(l_image_width, l_size), l_largest))
                    let l_h = jr.as_i(jr.div(jr.mul(l_image_height, l_size), l_largest))
                    jr.call(l_image, "draw_6", [l_g, jr.sub(l_mid, jr.div(l_w, jr.JInt(2))), jr.add(jr.add(l_top, jr.JInt(20)), jr.div(jr.sub(l_size, l_h), jr.JInt(2))), jr.JInt(0), l_w, l_h])
                    Nil
                }
                    False -> Nil
                }
                jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(21)])])
                jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.get_field(l_card, "name"), l_mid, jr.sub(jr.add(l_top, l_height), jr.JInt(176))])
                jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.JInt(15)])])
                jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.get_field(l_card, "description"), l_mid, jr.sub(jr.add(l_top, l_height), jr.JInt(148))])
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(l_card, "stats"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_row = jr.as_i(jr.add(jr.sub(jr.add(l_top, l_height), jr.JInt(112)), jr.mul(jr.JInt(27), jr.get(l_i))))
                    let l_start = jr.as_i(jr.add(jr.sub(l_mid, jr.div(l_width, jr.JInt(2))), jr.JInt(82)))
                    jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.aget(jr.get_field(this, "labels"), jr.add(jr.get(l_i), jr.JInt(1))), jr.add(jr.sub(l_mid, jr.div(l_width, jr.JInt(2))), jr.JInt(44)), l_row])
                    jr.call_static("GDSettingsDialog", "box_6", [l_g, l_start, jr.sub(l_row, jr.JInt(5)), jr.sub(l_width, jr.JInt(100)), jr.JInt(10), jr.JInt(jr.wrap_i(0x14263e))])
                    jr.call_static("GDSettingsDialog", "box_6", [l_g, l_start, jr.sub(l_row, jr.JInt(5)), jr.div(jr.mul(jr.sub(l_width, jr.JInt(100)), jr.aget(jr.get_field(l_card, "stats"), jr.get(l_i))), jr.JInt(100)), jr.JInt(10), jr.JInt(jr.wrap_i(0x50d6bc))])
                    Nil
                })
                    Nil
                }
                case jr.truth(case jr.truth(jr.get_field(l_card, "locked")) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "selected"), "equals_1", [jr.get_field(l_card, "id")]) }) {
                    True -> {
                    jr.call_static("GDSettingsDialog", "center_4", [l_g, case jr.truth(jr.get_field(l_card, "locked")) { True -> jr.concat(jr.concat(jr.aget(jr.get_field(this, "labels"), jr.JInt(6)), jr.JStr(" ")), jr.get_field(l_card, "price")) False -> jr.aget(jr.get_field(this, "labels"), jr.JInt(5)) }, l_mid, jr.sub(jr.add(l_top, l_height), jr.JInt(24))])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(23)])])
            jr.call_static("GDCharacterSelector", "button_6", [l_g, jr.get_field(this, "bounds"), jr.JInt(0), l_x, l_y, jr.JStr("<")])
            jr.call_static("GDCharacterSelector", "button_6", [l_g, jr.get_field(this, "bounds"), jr.JInt(1), l_x, l_y, jr.JStr(">")])
            jr.call_static("GDCharacterSelector", "button_6", [l_g, jr.get_field(this, "bounds"), jr.JInt(2), l_x, l_y, case jr.truth(jr.get_field(jr.call(jr.get_field(this, "cards"), "get_1", [jr.get_field(this, "focused")]), "locked")) { True -> jr.aget(jr.get_field(this, "labels"), jr.JInt(6)) False -> jr.aget(jr.get_field(this, "labels"), jr.JInt(4)) }])
            Nil
        }, [], fn() {
            jr.call(l_g, "setFont_1", [l_original])
            jr.call(l_g, "setColor_1", [l_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_labels, l_bounds, l_animations] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "labels", l_labels)
        jr.set_field(this, "bounds", l_bounds)
        jr.set_field(this, "animations", l_animations)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCharacterSelector",
        "org.allbinary.game.canvas.GDCharacterSelector",
        "Object",
        [],
        False,
        [#("cards", jr.JNull), #("labels", jr.JNull), #("bounds", jr.JNull), #("animations", jr.JNull), #("focused", jr.JInt(0)), #("selected", jr.JNull), #("lockedChoice", jr.JNull), #("selectedFrame", jr.JLong(0)), #("lockedFrame", jr.JLong(0)), #("inputFrame", jr.JLong(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("reset_0", [], False, c1_m14__reset), 
            jr.Method("find_1", ["String"], False, c1_m15__find), 
            jr.Method("add_2", ["GDInstructionState", "GDCharacterSelector$Card"], False, c1_m16__add), 
            jr.Method("confirm_2", ["GDCharacterSelector$Card", "long"], False, c1_m17__confirm), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m18__input), 
            jr.Method("process_3", ["GDInstruction", "GDGameLayer", "String"], False, c1_m19__process), 
            jr.Method("selected_0", [], False, c1_m20__selected), 
            jr.Method("lockedChoice_0", [], False, c1_m21__lockedchoice), 
            jr.Method("focused_0", [], False, c1_m22__focused), 
            jr.Method("button_6", ["Graphics", "intArr", "int", "int", "int", "String"], True, c1_m23__button), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m24__paint), 
            jr.Method("jinit_3", ["StringArr", "intArr", "StringArrArr"], False, c1_jinit13)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDCharacterSelector$Card

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stats", jr.new_array("I", 1, [jr.JInt(3)]))
    jr.set_field(this, "images", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_name, l_description, l_animation] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "id", l_id)
            jr.set_field(this, "name", l_name)
            jr.set_field(this, "description", l_description)
            jr.set_field(this, "animation", l_animation)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDCharacterSelector$Card",
        "org.allbinary.game.canvas.GDCharacterSelector$Card",
        "Object",
        [],
        False,
        [#("id", jr.JNull), #("name", jr.JNull), #("description", jr.JNull), #("animation", jr.JNull), #("stats", jr.JNull), #("images", jr.JNull), #("locked", jr.JBool(False)), #("price", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_4", ["String", "String", "String", "String"], False, c2_jinit9)],
        c2_jfields,
        c2_jclinit,
    )
}

