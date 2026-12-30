// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDSettingsDialog

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "rows", jr.new("ArrayList", []))
    jr.set_field(this, "categories", jr.new("ArrayList", []))
    jr.set_field(this, "previousScale", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "lastInput", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "changed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "moved", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "clicked", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSettingsDialog", "EMPTY", jr.new("GDSettingsDialog", [jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JBool(False), jr.JStr(""), jr.JStr(""), jr.JStr(""), jr.new_array("I", 1, [jr.JInt(0)]), jr.new_array("L", 1, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m29__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_item, l_caption, l_category] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "rows"), fn(l_row) { {
            case jr.truth(jr.call(jr.get_field(jr.get_field(l_row, "item"), "id"), "equals_1", [jr.get_field(l_item, "id")])) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            let l_shared = jr.call(jr.get_field(l_state, "dialogs"), "register_3", [l_state, this, l_item])
            jr.call(jr.get_field(this, "rows"), "add_1", [jr.new("GDSettingsDialog$Row", [l_shared, l_caption, l_category])])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "categories"), "contains_1", [l_category]))) {
            True -> {
            jr.call(jr.get_field(this, "categories"), "add_1", [l_category])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m30__slider(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_id, l_label, l_low, l_high, l_initial, l_step, l_suffix, l_group] = jargs
    let l_low = jr.as_d(l_low)
    let l_high = jr.as_d(l_high)
    let l_initial = jr.as_d(l_initial)
    let l_step = jr.as_d(l_step)
        jr.call(this, "add_4", [l_state, jr.new("GDSettingsDialog$Item", [jr.get_static("GDSettingsDialog", "SLIDER"), l_id, l_low, l_high, l_step, l_initial, jr.new_array("L", 1, [jr.JInt(0)]), l_suffix]), l_label, l_group])
    jr.JNull
}

fn c1_m31__toggle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_id, l_label, l_on, l_group] = jargs
        jr.call(this, "add_4", [l_state, jr.new("GDSettingsDialog$Item", [jr.get_static("GDSettingsDialog", "TOGGLE"), l_id, jr.JInt(0), jr.JInt(1), jr.JInt(1), case jr.truth(l_on) { True -> jr.JInt(1) False -> jr.JInt(0) }, jr.new_array("L", 1, [jr.JInt(0)]), jr.JStr("")]), l_label, l_group])
    jr.JNull
}

fn c1_m32__choice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_id, l_label, l_values, l_initial, l_group] = jargs
    let l_initial = jr.as_i(l_initial)
        let l_options = jr.call(l_values, "split_1", [jr.JStr(",")])
        jr.call(this, "add_4", [l_state, jr.new("GDSettingsDialog$Item", [jr.get_static("GDSettingsDialog", "CHOICE"), l_id, jr.JInt(0), jr.sub(jr.alen(l_options), jr.JInt(1)), jr.JInt(1), l_initial, l_options, jr.JStr("")]), l_label, l_group])
    jr.JNull
}

fn c1_m33__describe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_text] = jargs
        jr.for_each_simple(jr.get_field(this, "rows"), fn(l_row) { {
            case jr.truth(jr.call(jr.get_field(jr.get_field(l_row, "item"), "id"), "equals_1", [l_id])) {
                True -> {
                jr.set_field(l_row, "description", l_text)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.JNull
}

fn c1_m34__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(this, "rows"), "clear_0", [])
        jr.call(jr.get_field(this, "categories"), "clear_0", [])
        jr.set_field(this, "lastInput", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "moved", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "changed", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "clicked", jr.JStr(""))
        jr.call(l_layer, "setVisible_1", [jr.JBool(False)])
    jr.JNull
}

fn c1_m35__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
        case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isVisible_0", []))) { True -> jr.get_field(this, "freeze") False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "previousScale", jr.as_d(jr.get_field(l_state, "timeScale")))
            jr.set_field(l_state, "timeScale", jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.get_field(this, "pause"))) {
            True -> {
            jr.set_field(jr.get_field(l_state, "dialogs"), "active", jr.get_field(this, "storage"))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "page", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "selection", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "first", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "lastInput", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
        jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "clicked", jr.JStr(""))
        jr.call(l_layer, "setVisible_1", [jr.JBool(True)])
    jr.JNull
}

fn c1_m36__close(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
        case jr.truth(jr.get_field(this, "freeze")) {
            True -> {
            jr.set_field(l_state, "timeScale", jr.as_d(jr.get_field(this, "previousScale")))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "closed", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
        jr.call(l_layer, "setVisible_1", [jr.JBool(False)])
    jr.JNull
}

fn c1_m37__page(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "page"))
}

fn c1_m38__rowcount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "rows"), "size_0", []))
}

fn c1_m39__wasclosed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "closed"), l_frame)
}

fn c1_m40__moved(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "moved"), l_frame)
}

fn c1_m41__changed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "changed"), l_frame)
}

fn c1_m42__clicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    case jr.truth(jr.not(jr.call(l_name, "isEmpty_0", []))) { True -> jr.call(jr.get_field(this, "clicked"), "equalsIgnoreCase_1", [l_name]) False -> jr.JBool(False) }
}

fn c1_m43__count(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "pause")) {
            True -> {
            jr.ret(jr.as_i(jr.alen(jr.get_field(this, "buttons"))))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "categories"), "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            let l_category = jr.call(jr.get_field(this, "categories"), "get_1", [jr.get_field(this, "page")])
            jr.for_each_simple(jr.get_field(this, "rows"), fn(l_row) { {
            case jr.truth(jr.call(jr.get_field(l_row, "category"), "equals_1", [l_category])) {
                True -> {
                jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.get(l_count)))
        jr.JNull
    })
}

fn c1_m44__row(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            let l_category = jr.call(jr.get_field(this, "categories"), "get_1", [jr.get_field(this, "page")])
            let l_current = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each_simple(jr.get_field(this, "rows"), fn(l_row) { {
            case jr.truth(case jr.truth(jr.call(jr.get_field(l_row, "category"), "equals_1", [l_category])) { True -> jr.eq(jr.incr(fn() { jr.get(l_current) }, fn(jv) { jr.set(l_current, jv) }, 1, True), l_index) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(l_row)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.throw(jr.new("IndexOutOfBoundsException", [jr.concat(jr.JStr("Settings row "), l_index)]))
        jr.JNull
    })
}

fn c1_m45__capacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.get_field(this, "pause")) {
            True -> {
            jr.ret(jr.as_i(jr.alen(jr.get_field(this, "buttons"))))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.div(jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(22)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2))), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(6)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2))))])))
        jr.JNull
    })
}

fn c1_m46__top(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(4)), jr.mul(jr.sub(l_index, jr.get_field(this, "first")), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(6)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2))))))
}

fn c1_m47__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_bounds, l_offset, l_x, l_y] = jargs
    let l_offset = jr.as_i(l_offset)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.aget(l_bounds, l_offset))) { True -> jr.ge(l_y, jr.aget(l_bounds, jr.add(l_offset, jr.JInt(1)))) False -> jr.JBool(False) }) { True -> jr.lt(l_x, jr.add(jr.aget(l_bounds, l_offset), jr.aget(l_bounds, jr.add(l_offset, jr.JInt(2))))) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(jr.aget(l_bounds, jr.add(l_offset, jr.JInt(1))), jr.aget(l_bounds, jr.add(l_offset, jr.JInt(3))))) False -> jr.JBool(False) }
}

fn c1_m48__adjust(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_item, l_desired] = jargs
    let l_desired = jr.as_d(l_desired)
        let l_previous = jr.as_d(jr.get_field(l_item, "value"))
        jr.call(l_item, "assign_1", [l_desired])
        case jr.truth(jr.ne(l_previous, jr.get_field(l_item, "value"))) {
            True -> {
            jr.set_field(this, "changed", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.call(jr.get_field(l_state, "dialogs"), "write_3", [l_state, this, l_item])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m49__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_index] = jargs
    let l_index = jr.as_i(l_index)
        case jr.truth(jr.ne(jr.get_field(this, "selection"), l_index)) {
            True -> {
            jr.set_field(this, "moved", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "selection", jr.as_i(l_index))
        jr.set_field(this, "first", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.get_field(this, "first"), l_index])])))
        case jr.truth(jr.ge(l_index, jr.add(jr.get_field(this, "first"), jr.call(this, "capacity_0", [])))) {
            True -> {
            jr.set_field(this, "first", jr.as_i(jr.add(jr.sub(l_index, jr.call(this, "capacity_0", [])), jr.JInt(1))))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m50__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
            case jr.truth(jr.eq(jr.get_field(this, "lastInput"), l_frame)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "lastInput", jr.as_j(l_frame))
            jr.set_field(this, "clicked", jr.JStr(""))
            case jr.truth(jr.not(jr.call(l_layer, "isVisible_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_px = jr.as_i(jr.call(l_state, "dialogCoordinate_2", [l_layer, jr.JBool(True)]))
            let l_py = jr.as_i(jr.call(l_state, "dialogCoordinate_2", [l_layer, jr.JBool(False)]))
            case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "closeOnEscape")) { True -> jr.call(l_state, "justPressed_1", [jr.JStr("Escape")]) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.not(jr.get_field(this, "pause"))) { True -> jr.call_static("GDSettingsDialog", "contains_4", [jr.get_field(this, "bounds"), jr.JInt(11), l_px, l_py]) False -> jr.JBool(False) } }) {
            True -> {
            jr.call(this, "close_2", [l_state, l_layer])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.get_field(this, "pause"))) {
            True -> {
            case jr.truth(jr.call_static("GDSettingsDialog", "contains_4", [jr.get_field(this, "bounds"), jr.JInt(15), l_px, l_py])) {
                True -> {
                jr.for_each_simple(jr.get_field(this, "rows"), fn(l_row) { {
                    jr.call(this, "adjust_3", [l_state, jr.get_field(l_row, "item"), jr.get_field(jr.get_field(l_row, "item"), "initial")])
                    Nil
                } })
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(jr.get_field(this, "categories"), "size_0", []), jr.JInt(1))) { True -> jr.ge(l_py, jr.aget(jr.get_field(this, "bounds"), jr.JInt(8))) False -> jr.JBool(False) }) { True -> jr.lt(l_py, jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(8)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(10)))) False -> jr.JBool(False) }) { True -> jr.ge(l_px, jr.aget(jr.get_field(this, "bounds"), jr.JInt(7))) False -> jr.JBool(False) }) {
                True -> {
                let l_requested = jr.as_i(jr.div(jr.sub(l_px, jr.aget(jr.get_field(this, "bounds"), jr.JInt(7))), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(9)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2)))))
                case jr.truth(case jr.truth(jr.lt(l_requested, jr.call(jr.get_field(this, "categories"), "size_0", []))) { True -> jr.ne(l_requested, jr.get_field(this, "page")) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(this, "page", jr.as_i(l_requested))
                    jr.set_field(this, "first", jr.as_i(jr.JInt(0)))
                    jr.set_field(this, "selection", jr.as_i(jr.JInt(0)))
                    jr.set_field(this, "moved", jr.as_j(l_frame))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            let l_count = jr.as_i(jr.call(this, "count_0", []))
            case jr.truth(jr.eq(l_count, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Up")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("w")]) }) {
            True -> {
            jr.call(this, "select_2", [l_state, jr.rem(jr.sub(jr.add(jr.get_field(this, "selection"), l_count), jr.JInt(1)), l_count)])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Down")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("s")]) }) {
            True -> {
            jr.call(this, "select_2", [l_state, jr.rem(jr.add(jr.get_field(this, "selection"), jr.JInt(1)), l_count)])
            Nil
        }
            False -> Nil
        }
            let l_left = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(3)))
            let l_width = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(5)))
            let l_hit = jr.cell(jr.JBool(False))
            case jr.truth(case jr.truth(jr.ge(l_px, l_left)) { True -> jr.lt(l_px, jr.add(l_left, l_width)) False -> jr.JBool(False) }) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.get_field(this, "first")))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call_static("Math", "min_2", [l_count, jr.add(jr.get_field(this, "first"), jr.call(this, "capacity_0", []))])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                case jr.truth(case jr.truth(jr.ge(l_py, jr.call(this, "top_1", [jr.get(l_i)]))) { True -> jr.lt(l_py, jr.add(jr.call(this, "top_1", [jr.get(l_i)]), jr.aget(jr.get_field(this, "bounds"), jr.JInt(6)))) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "select_2", [l_state, jr.get(l_i)])
                    jr.set(l_hit, jr.JBool(True))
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
            let l_confirm = case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Return")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Space")]) }
            case jr.truth(jr.get_field(this, "pause")) {
            True -> {
            case jr.truth(case jr.truth(jr.get(l_hit)) { True -> jr.JBool(True) False -> l_confirm }) {
                True -> {
                jr.set_field(this, "clicked", jr.aget(jr.get_field(this, "buttons"), jr.get_field(this, "selection")))
                jr.call(this, "close_2", [l_state, l_layer])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_previous = case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Left")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("a")]) }
            let l_next = case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Right")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("d")]) }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get(l_hit))) { True -> jr.not(l_previous) False -> jr.JBool(False) }) { True -> jr.not(l_next) False -> jr.JBool(False) }) { True -> jr.not(l_confirm) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_item = jr.get_field(jr.call(this, "row_1", [jr.get_field(this, "selection")]), "item")
            case jr.truth(jr.eq(jr.get_field(l_item, "kind"), jr.get_static("GDSettingsDialog", "TOGGLE"))) {
            True -> {
            jr.call(this, "adjust_3", [l_state, l_item, case jr.truth(jr.ge(jr.get_field(l_item, "value"), jr.JDouble(0.5))) { True -> jr.JInt(0) False -> jr.JInt(1) }])
            Nil
        }
            False -> case jr.truth(jr.eq(jr.get_field(l_item, "kind"), jr.get_static("GDSettingsDialog", "CHOICE"))) {
            True -> {
            let l_step = jr.as_i(case jr.truth(case jr.truth(l_previous) { True -> jr.JBool(True) False -> case jr.truth(jr.get(l_hit)) { True -> jr.lt(l_px, jr.add(l_left, jr.div(jr.mul(l_width, jr.JInt(3)), jr.JInt(5)))) False -> jr.JBool(False) } }) { True -> jr.JInt(-1) False -> jr.JInt(1) })
            let l_size = jr.as_i(jr.alen(jr.get_field(l_item, "choices")))
            case jr.truth(jr.gt(l_size, jr.JInt(0))) {
                True -> {
                jr.call(this, "adjust_3", [l_state, l_item, jr.rem(jr.add(jr.add(jr.to_i(jr.get_field(l_item, "value")), l_size), l_step), l_size)])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> case jr.truth(jr.get(l_hit)) {
            True -> {
            let l_slider_left = jr.as_i(jr.add(l_left, jr.div(l_width, jr.JInt(2))))
            let l_fraction = jr.as_d(jr.div(jr.to_d(jr.sub(l_px, l_slider_left)), jr.to_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.div(l_width, jr.JInt(2)), jr.JInt(100))]))))
            jr.call(this, "adjust_3", [l_state, l_item, jr.add(jr.get_field(l_item, "low"), jr.mul(jr.sub(jr.get_field(l_item, "high"), jr.get_field(l_item, "low")), jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), l_fraction])])))])
            Nil
        }
            False -> case jr.truth(jr.not(l_confirm)) {
            True -> {
            jr.call(this, "adjust_3", [l_state, l_item, jr.add(jr.get_field(l_item, "value"), case jr.truth(l_previous) { True -> jr.neg(jr.get_field(l_item, "step")) False -> jr.get_field(l_item, "step") })])
            Nil
        }
            False -> Nil
        }
        }
        }
        }
        jr.JNull
    })
}

fn c1_m51__box(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_left, l_top, l_w, l_h, l_color] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    let l_color = jr.as_i(l_color)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_w, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_h, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(l_g, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_color)])
            case jr.truth(case jr.truth(jr.lt(l_w, jr.JInt(12))) { True -> jr.JBool(True) False -> jr.lt(l_h, jr.JInt(12)) }) {
            True -> {
            jr.call(l_g, "fillRect_4", [l_left, l_top, l_w, l_h])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(l_g, "fillRect_4", [l_left, jr.add(l_top, jr.JInt(4)), l_w, jr.sub(l_h, jr.JInt(8))])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(1)), jr.add(l_top, jr.JInt(2)), jr.sub(l_w, jr.JInt(2)), jr.JInt(2)])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(1)), jr.sub(jr.add(l_top, l_h), jr.JInt(4)), jr.sub(l_w, jr.JInt(2)), jr.JInt(2)])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(2)), jr.add(l_top, jr.JInt(1)), jr.sub(l_w, jr.JInt(4)), jr.JInt(1)])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(2)), jr.sub(jr.add(l_top, l_h), jr.JInt(2)), jr.sub(l_w, jr.JInt(4)), jr.JInt(1)])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(4)), l_top, jr.sub(l_w, jr.JInt(8)), jr.JInt(1)])
            jr.call(l_g, "fillRect_4", [jr.add(l_left, jr.JInt(4)), jr.sub(jr.add(l_top, l_h), jr.JInt(1)), jr.sub(l_w, jr.JInt(8)), jr.JInt(1)])
        jr.JNull
    })
}

fn c1_m52__text(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_label, l_left, l_middle, l_color] = jargs
    let l_left = jr.as_i(l_left)
    let l_middle = jr.as_i(l_middle)
    let l_color = jr.as_i(l_color)
        jr.call(l_g, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_color)])
        jr.call(l_g, "drawString_4", [l_label, l_left, jr.sub(l_middle, jr.div(jr.call(jr.call(l_g, "getFont_0", []), "getHeight_0", []), jr.JInt(2))), jr.bor(jr.get_static("Graphics", "TOP"), jr.get_static("Graphics", "LEFT"))])
    jr.JNull
}

fn c1_m53__center(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_label, l_x, l_middle] = jargs
    let l_x = jr.as_i(l_x)
    let l_middle = jr.as_i(l_middle)
        jr.call_static("GDSettingsDialog", "text_5", [l_g, l_label, jr.sub(l_x, jr.div(jr.call(jr.call(l_g, "getFont_0", []), "stringWidth_1", [l_label]), jr.JInt(2))), l_middle, jr.JInt(jr.wrap_i(0xffffff))])
    jr.JNull
}

fn c1_m54__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_original = jr.call(l_graphics, "getFont_0", [])
        let l_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
        let l_width = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)))
        let l_height = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)))
        let l_accent = jr.as_i(case jr.truth(jr.get_field(this, "pause")) { True -> jr.JInt(jr.wrap_i(0x9959ba)) False -> jr.JInt(jr.wrap_i(0x316eaf)) })
        jr.try_catch(fn() {
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.JInt(16)), jr.add(l_y, jr.JInt(16)), jr.sub(l_width, jr.JInt(32)), jr.sub(l_height, jr.JInt(32)), jr.JInt(jr.wrap_i(0x172640))])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(30)])])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "title"), jr.add(l_x, jr.div(l_width, jr.JInt(2))), jr.add(l_y, jr.JInt(58))])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(22)])])
            case jr.truth(jr.not(jr.get_field(this, "pause"))) {
                True -> {
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(11))), jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(12))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(13)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(14)), jr.JInt(jr.wrap_i(0x953a64))])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.JStr("X"), jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(11))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(13)), jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(12))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(14)), jr.JInt(2)))])
                case jr.truth(jr.gt(jr.call(jr.get_field(this, "categories"), "size_0", []), jr.JInt(1))) {
                    True -> {
                    {
                        let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                        jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "categories"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                        let l_left = jr.as_i(jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(7))), jr.mul(jr.get(l_i), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(9)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2))))))
                        jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(8))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(9)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(10)), case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "page"))) { True -> l_accent False -> jr.JInt(jr.wrap_i(0x324763)) }])
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.call(jr.get_field(this, "categories"), "get_1", [jr.get(l_i)]), jr.add(l_left, jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(9)), jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(8))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(10)), jr.JInt(2)))])
                        Nil
                    })
                        Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(15))), jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(16))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(17)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(18)), jr.JInt(jr.wrap_i(0x804666))])
                jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "resetLabel"), jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(15))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(17)), jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(16))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(18)), jr.JInt(2)))])
                case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(this, "count_0", []), jr.JInt(0))) { True -> jr.not(jr.call(jr.get_field(jr.call(this, "row_1", [jr.get_field(this, "selection")]), "description"), "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.gt(l_width, jr.JInt(700)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.JInt(18)])])
                    jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.get_field(jr.call(this, "row_1", [jr.get_field(this, "selection")]), "description"), jr.add(jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(15))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(17))), jr.JInt(14)), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(16))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(18)), jr.JInt(2))), jr.JInt(jr.wrap_i(0xbbcde4))])
                    jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(22)])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            let l_left = jr.as_i(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(3))))
            let l_w = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(5)))
            let l_h = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(6)))
            {
                let l_i = jr.cell(jr.as_i(jr.get_field(this, "first")))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call_static("Math", "min_2", [jr.call(this, "count_0", []), jr.add(jr.get_field(this, "first"), jr.call(this, "capacity_0", []))])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_top = jr.as_i(jr.add(l_y, jr.call(this, "top_1", [jr.get(l_i)])))
                let l_middle = jr.as_i(jr.add(l_top, jr.div(l_h, jr.JInt(2))))
                jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, l_top, l_w, l_h, case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "selection"))) { True -> l_accent False -> jr.JInt(jr.wrap_i(0x2a415e)) }])
                case jr.truth(jr.get_field(this, "pause")) {
                    True -> {
                    jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.aget(jr.get_field(this, "buttons"), jr.get(l_i)), jr.add(l_left, jr.div(l_w, jr.JInt(2))), l_middle])
                    Nil
                }
                    False -> {
                    let l_row = jr.call(this, "row_1", [jr.get(l_i)])
                    let l_item = jr.get_field(l_row, "item")
                    jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.get_field(l_row, "caption"), jr.add(l_left, jr.JInt(16)), l_middle, jr.JInt(jr.wrap_i(0xffffff))])
                    case jr.truth(jr.eq(jr.get_field(l_item, "kind"), jr.get_static("GDSettingsDialog", "SLIDER"))) {
                        True -> {
                        let l_track = jr.as_i(jr.add(l_left, jr.div(l_w, jr.JInt(2))))
                        let l_range = jr.as_i(jr.sub(jr.div(l_w, jr.JInt(2)), jr.JInt(100)))
                        let l_fill = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.div(jr.mul(l_range, jr.sub(jr.get_field(l_item, "value"), jr.get_field(l_item, "low"))), jr.call_static("Math", "max_2", [jr.JDouble(0.000001), jr.sub(jr.get_field(l_item, "high"), jr.get_field(l_item, "low"))]))])))
                        jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_track, jr.sub(l_middle, jr.JInt(4)), l_range, jr.JInt(8), jr.JInt(jr.wrap_i(0x101c2b))])
                        case jr.truth(jr.gt(l_fill, jr.JInt(0))) {
                            True -> {
                            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_track, jr.sub(l_middle, jr.JInt(4)), l_fill, jr.JInt(8), jr.JInt(jr.wrap_i(0x88d9ed))])
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0xffffffff))])
                        jr.call(l_graphics, "fillArc_6", [jr.sub(jr.add(l_track, l_fill), jr.JInt(8)), jr.sub(l_middle, jr.JInt(8)), jr.JInt(16), jr.JInt(16), jr.JInt(0), jr.JInt(360)])
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.call(l_item, "label_0", []), jr.sub(jr.add(l_left, l_w), jr.JInt(51)), l_middle])
                        Nil
                    }
                        False -> case jr.truth(jr.eq(jr.get_field(l_item, "kind"), jr.get_static("GDSettingsDialog", "TOGGLE"))) {
                        True -> {
                        jr.call_static("GDSettingsDialog", "box_6", [l_graphics, jr.sub(jr.add(l_left, l_w), jr.JInt(108)), jr.add(l_top, jr.JInt(14)), jr.JInt(90), jr.sub(l_h, jr.JInt(28)), case jr.truth(jr.ge(jr.get_field(l_item, "value"), jr.JDouble(0.5))) { True -> jr.JInt(jr.wrap_i(0x267958)) False -> jr.JInt(jr.wrap_i(0x536079)) }])
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.call(l_item, "label_0", []), jr.sub(jr.add(l_left, l_w), jr.JInt(63)), l_middle])
                        Nil
                    }
                        False -> {
                        jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.concat(jr.concat(jr.JStr("<  "), jr.call(l_item, "label_0", [])), jr.JStr("  >")), jr.add(l_left, jr.div(jr.mul(jr.JInt(3), l_w), jr.JInt(4))), l_middle])
                        Nil
                    }
                    }
                    }
                    Nil
                }
                }
                Nil
            })
                Nil
            }
            Nil
        }, [], fn() {
            jr.call(l_graphics, "setFont_1", [l_original])
            jr.call(l_graphics, "setColor_1", [l_color])
            Nil
        })
    jr.JNull
}

fn c1_jinit28(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pause, l_freeze, l_save, l_close_on_escape, l_title, l_storage, l_reset_label, l_bounds, l_buttons] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "pause", l_pause)
        jr.set_field(this, "freeze", l_freeze)
        jr.set_field(this, "save", l_save)
        jr.set_field(this, "closeOnEscape", l_close_on_escape)
        jr.set_field(this, "title", l_title)
        jr.set_field(this, "storage", l_storage)
        jr.set_field(this, "resetLabel", l_reset_label)
        jr.set_field(this, "bounds", l_bounds)
        jr.set_field(this, "buttons", l_buttons)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSettingsDialog",
        "org.allbinary.game.canvas.GDSettingsDialog",
        "Object",
        [],
        False,
        [#("pause", jr.JBool(False)), #("freeze", jr.JBool(False)), #("save", jr.JBool(False)), #("closeOnEscape", jr.JBool(False)), #("title", jr.JNull), #("storage", jr.JNull), #("resetLabel", jr.JNull), #("bounds", jr.JNull), #("buttons", jr.JNull), #("rows", jr.JNull), #("categories", jr.JNull), #("page", jr.JInt(0)), #("selection", jr.JInt(0)), #("first", jr.JInt(0)), #("previousScale", jr.JDouble(0.0)), #("lastInput", jr.JLong(0)), #("changed", jr.JLong(0)), #("moved", jr.JLong(0)), #("closed", jr.JLong(0)), #("clicked", jr.JNull)],
        [#("EMPTY", jr.JNull), #("SLIDER", jr.as_i(jr.JInt(0))), #("TOGGLE", jr.as_i(jr.JInt(1))), #("CHOICE", jr.as_i(jr.JInt(2)))],
        [
            jr.Method("add_4", ["GDInstructionState", "GDSettingsDialog$Item", "String", "String"], False, c1_m29__add), 
            jr.Method("slider_9", ["GDInstructionState", "String", "String", "double", "double", "double", "double", "String", "String"], False, c1_m30__slider), 
            jr.Method("toggle_5", ["GDInstructionState", "String", "String", "boolean", "String"], False, c1_m31__toggle), 
            jr.Method("choice_6", ["GDInstructionState", "String", "String", "String", "int", "String"], False, c1_m32__choice), 
            jr.Method("describe_2", ["String", "String"], False, c1_m33__describe), 
            jr.Method("reset_1", ["GDGameLayer"], False, c1_m34__reset), 
            jr.Method("open_2", ["GDInstructionState", "GDGameLayer"], False, c1_m35__open), 
            jr.Method("close_2", ["GDInstructionState", "GDGameLayer"], False, c1_m36__close), 
            jr.Method("page_0", [], False, c1_m37__page), 
            jr.Method("rowCount_0", [], False, c1_m38__rowcount), 
            jr.Method("wasClosed_1", ["long"], False, c1_m39__wasclosed), 
            jr.Method("moved_1", ["long"], False, c1_m40__moved), 
            jr.Method("changed_1", ["long"], False, c1_m41__changed), 
            jr.Method("clicked_1", ["String"], False, c1_m42__clicked), 
            jr.Method("count_0", [], False, c1_m43__count), 
            jr.Method("row_1", ["int"], False, c1_m44__row), 
            jr.Method("capacity_0", [], False, c1_m45__capacity), 
            jr.Method("top_1", ["int"], False, c1_m46__top), 
            jr.Method("contains_4", ["intArr", "int", "int", "int"], True, c1_m47__contains), 
            jr.Method("adjust_3", ["GDInstructionState", "GDSettingsDialog$Item", "double"], False, c1_m48__adjust), 
            jr.Method("select_2", ["GDInstructionState", "int"], False, c1_m49__select), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m50__input), 
            jr.Method("box_6", ["Graphics", "int", "int", "int", "int", "int"], True, c1_m51__box), 
            jr.Method("text_5", ["Graphics", "String", "int", "int", "int"], True, c1_m52__text), 
            jr.Method("center_4", ["Graphics", "String", "int", "int"], True, c1_m53__center), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m54__paint), 
            jr.Method("jinit_9", ["boolean", "boolean", "boolean", "boolean", "String", "String", "String", "intArr", "StringArr"], False, c1_jinit28)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSettingsDialog$Values

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "settings", jr.new("HashMap", []))
    jr.set_field(this, "active", jr.JStr(""))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__bind(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_client] = jargs
            jr.set_field(this, "client", l_client)
    jr.JNull
}

fn c2_m5__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.call(jr.get_field(this, "settings"), "clear_0", [])
            jr.set_field(this, "active", jr.JStr(""))
    jr.JNull
}

fn c2_m6__register(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_dialog, l_item] = jargs
    jr.method(fn() {
                jr.set_field(this, "active", jr.get_field(l_dialog, "storage"))
                let l_key = jr.concat(jr.concat(jr.get_field(this, "active"), jr.JStr("/")), jr.get_field(l_item, "id"))
                case jr.truth(jr.call(jr.get_field(this, "settings"), "containsKey_1", [l_key])) {
                True -> {
                jr.ret(jr.call(jr.get_field(this, "settings"), "get_1", [l_key]))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.get_field(l_dialog, "save")) { True -> jr.not(jr.call(jr.get_field(this, "active"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                True -> {
                let l_record = jr.call(l_state, "load_3", [jr.get_field(this, "active"), jr.get_field(this, "client"), jr.JBool(True)])
                case jr.truth(jr.call(l_record, "has_1", [jr.get_field(l_item, "id")])) {
                    True -> {
                    let l_entry = jr.call(l_record, "get_1", [jr.get_field(l_item, "id")])
                    let l_number = case jr.truth(jr.instance_of(l_entry, "JSONObject")) { True -> jr.call(l_entry, "get_1", [jr.JStr("value")]) False -> l_entry }
                    jr.call(l_item, "assign_1", [jr.call_static("Double", "parseDouble_1", [jr.call(l_number, "toString_0", [])])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
                jr.call(jr.get_field(this, "settings"), "put_2", [l_key, l_item])
                jr.ret(l_item)
        jr.JNull
    })
}

fn c2_m7__write(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_dialog, l_item] = jargs
            jr.set_field(this, "active", jr.get_field(l_dialog, "storage"))
            case jr.truth(case jr.truth(jr.get_field(l_dialog, "save")) { True -> jr.not(jr.call(jr.get_field(this, "active"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_state, "storeValue_5", [jr.get_field(this, "active"), jr.call(l_state, "load_3", [jr.get_field(this, "active"), jr.get_field(this, "client"), jr.JBool(False)]), jr.get_field(l_item, "id"), jr.get_field(l_item, "value"), jr.get_field(this, "client")])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_m8__number(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
            let l_key = jr.concat(jr.concat(jr.get_field(this, "active"), jr.JStr("/")), l_id)
    jr.as_d(case jr.truth(jr.call(jr.get_field(this, "settings"), "containsKey_1", [l_key])) { True -> jr.get_field(jr.call(jr.get_field(this, "settings"), "get_1", [l_key]), "value") False -> jr.JInt(0) })
}

fn c2_m9__label(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
            let l_key = jr.concat(jr.concat(jr.get_field(this, "active"), jr.JStr("/")), l_id)
    case jr.truth(jr.call(jr.get_field(this, "settings"), "containsKey_1", [l_key])) { True -> jr.call(jr.call(jr.get_field(this, "settings"), "get_1", [l_key]), "label_0", []) False -> jr.JStr("") }
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSettingsDialog$Values",
        "org.allbinary.game.canvas.GDSettingsDialog$Values",
        "Object",
        [],
        False,
        [#("settings", jr.JNull), #("active", jr.JNull), #("client", jr.JNull)],
        [],
        [
            jr.Method("bind_1", ["AbeClientInformationInterface"], False, c2_m4__bind), 
            jr.Method("clear_0", [], False, c2_m5__clear), 
            jr.Method("register_3", ["GDInstructionState", "GDSettingsDialog", "GDSettingsDialog$Item"], False, c2_m6__register), 
            jr.Method("write_3", ["GDInstructionState", "GDSettingsDialog", "GDSettingsDialog$Item"], False, c2_m7__write), 
            jr.Method("number_1", ["String"], False, c2_m8__number), 
            jr.Method("label_1", ["String"], False, c2_m9__label), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDSettingsDialog$Item

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m11__assign(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_requested] = jargs
    let l_requested = jr.as_d(l_requested)
            let l_snapped = jr.as_d(jr.add(jr.get_field(this, "low"), jr.mul(jr.call_static("Math", "round_1", [jr.div(jr.sub(l_requested, jr.get_field(this, "low")), jr.get_field(this, "step"))]), jr.get_field(this, "step"))))
            jr.set_field(this, "value", jr.as_d(jr.call_static("Math", "max_2", [jr.get_field(this, "low"), jr.call_static("Math", "min_2", [jr.get_field(this, "high"), jr.div(jr.call_static("Math", "round_1", [jr.mul(l_snapped, jr.JDouble(1000000.0))]), jr.JDouble(1000000.0))])])))
    jr.JNull
}

fn c3_m12__label(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                case jr.truth(jr.eq(jr.get_field(this, "kind"), jr.get_static("GDSettingsDialog", "TOGGLE"))) {
                True -> {
                jr.ret(case jr.truth(jr.ge(jr.get_field(this, "value"), jr.JDouble(0.5))) { True -> jr.JStr("On") False -> jr.JStr("Off") })
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "kind"), jr.get_static("GDSettingsDialog", "CHOICE"))) { True -> jr.gt(jr.alen(jr.get_field(this, "choices")), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call(jr.aget(jr.get_field(this, "choices"), jr.to_i(jr.get_field(this, "value"))), "trim_0", []))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.concat(case jr.truth(jr.eq(jr.get_field(this, "value"), jr.to_d(jr.to_j(jr.get_field(this, "value"))))) { True -> jr.call_static("Long", "toString_1", [jr.to_j(jr.get_field(this, "value"))]) False -> jr.call_static("Double", "toString_1", [jr.get_field(this, "value")]) }, jr.get_field(this, "suffix")))
        jr.JNull
    })
}

fn c3_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_id, l_low, l_high, l_step, l_initial, l_choices, l_suffix] = jargs
    let l_kind = jr.as_i(l_kind)
    let l_low = jr.as_d(l_low)
    let l_high = jr.as_d(l_high)
    let l_step = jr.as_d(l_step)
    let l_initial = jr.as_d(l_initial)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "kind", jr.as_i(l_kind))
            jr.set_field(this, "id", l_id)
            jr.set_field(this, "low", jr.as_d(l_low))
            jr.set_field(this, "high", jr.as_d(jr.call_static("Math", "max_2", [l_low, l_high])))
            jr.set_field(this, "step", jr.as_d(case jr.truth(jr.gt(l_step, jr.JDouble(0.0))) { True -> l_step False -> jr.JInt(1) }))
            jr.set_field(this, "initial", jr.as_d(l_initial))
            jr.set_field(this, "choices", l_choices)
            jr.set_field(this, "suffix", l_suffix)
            jr.call(this, "assign_1", [l_initial])
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDSettingsDialog$Item",
        "org.allbinary.game.canvas.GDSettingsDialog$Item",
        "Object",
        [],
        False,
        [#("kind", jr.JInt(0)), #("id", jr.JNull), #("low", jr.JDouble(0.0)), #("high", jr.JDouble(0.0)), #("step", jr.JDouble(0.0)), #("initial", jr.JDouble(0.0)), #("choices", jr.JNull), #("suffix", jr.JNull), #("value", jr.JDouble(0.0))],
        [],
        [
            jr.Method("assign_1", ["double"], False, c3_m11__assign), 
            jr.Method("label_0", [], False, c3_m12__label), 
            jr.Method("jinit_8", ["int", "String", "double", "double", "double", "double", "StringArr", "String"], False, c3_jinit10)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDSettingsDialog$Row

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "description", jr.JStr(""))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item, l_caption, l_category] = jargs
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "item", l_item)
            jr.set_field(this, "caption", l_caption)
            jr.set_field(this, "category", l_category)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDSettingsDialog$Row",
        "org.allbinary.game.canvas.GDSettingsDialog$Row",
        "Object",
        [],
        False,
        [#("item", jr.JNull), #("caption", jr.JNull), #("category", jr.JNull), #("description", jr.JNull)],
        [],
        [
            jr.Method("jinit_3", ["GDSettingsDialog$Item", "String", "String"], False, c4_jinit5)],
        c4_jfields,
        c4_jclinit,
    )
}

