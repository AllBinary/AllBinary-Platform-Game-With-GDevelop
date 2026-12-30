// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDShopDialog

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "items", jr.new("ArrayList", []))
    jr.set_field(this, "groups", jr.new("ArrayList", []))
    jr.set_field(this, "byId", jr.new("HashMap", []))
    jr.set_field(this, "equipped", jr.new("HashMap", []))
    jr.set_field(this, "balances", jr.new("HashMap", []))
    jr.set_field(this, "icons", jr.new("HashMap", []))
    jr.set_field(this, "last", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "bought", jr.JStr(""))
    jr.set_field(this, "failure", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDShopDialog", "EMPTY", jr.new("GDShopDialog", [jr.JStr(""), jr.JBool(False), jr.JBool(False), jr.new_array("I", 1, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m21__icon(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_texture] = jargs
        jr.call(jr.get_field(this, "icons"), "put_2", [l_key, l_texture])
    jr.JNull
}

fn c1_m22__money(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_currency] = jargs
    jr.as_i(jr.call(jr.get_field(this, "balances"), "getOrDefault_2", [l_currency, jr.JInt(0)]))
}

fn c1_m23__amount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "amount"))
}

fn c1_m24__count(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "items"), "size_0", []))
}

fn c1_m25__level(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.as_i(case jr.truth(jr.call(jr.get_field(this, "byId"), "containsKey_1", [l_id])) { True -> jr.get_field(jr.call(jr.get_field(this, "byId"), "get_1", [l_id]), "level") False -> jr.JInt(0) })
}

fn c1_m26__image(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    case jr.truth(jr.call(jr.get_field(this, "byId"), "containsKey_1", [l_id])) { True -> jr.get_field(jr.call(jr.get_field(this, "byId"), "get_1", [l_id]), "icon") False -> jr.JStr("") }
}

fn c1_m27__equipped(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_group] = jargs
    jr.call(jr.get_field(this, "equipped"), "getOrDefault_2", [l_group, jr.JStr("")])
}

fn c1_m28__failure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "failure")
}

fn c1_m29__bought(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "bought")
}

fn c1_m30__closed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    jr.eq(jr.get_field(this, "closed"), l_frame)
}

fn c1_m31__known(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.call(jr.get_field(this, "byId"), "containsKey_1", [l_id])
}

fn c1_m32__item(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.call(jr.get_field(this, "byId"), "get_1", [l_id])
}

fn c1_m33__money(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_currency, l_total] = jargs
    let l_total = jr.as_i(l_total)
        jr.call(jr.get_field(this, "balances"), "put_2", [l_currency, jr.call_static("Math", "max_2", [jr.JInt(0), l_total])])
    jr.JNull
}

fn c1_m34__amount(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_total] = jargs
    let l_total = jr.as_i(l_total)
        jr.set_field(this, "amount", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_total])))
    jr.JNull
}

fn c1_m35__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.call(jr.get_field(this, "items"), "clear_0", [])
        jr.call(jr.get_field(this, "groups"), "clear_0", [])
        jr.call(jr.get_field(this, "byId"), "clear_0", [])
        jr.call(jr.get_field(this, "equipped"), "clear_0", [])
        jr.call(jr.get_field(this, "balances"), "clear_0", [])
        jr.set_field(this, "amount", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "last", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "bought", jr.JStr(""))
        jr.set_field(this, "failure", jr.JStr(""))
        jr.call(l_layer, "setVisible_1", [jr.get_field(this, "counter")])
    jr.JNull
}

fn c1_m36__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_title, l_description, l_price, l_icon, l_category] = jargs
    let l_price = jr.as_i(l_price)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(l_id, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "byId"), "containsKey_1", [l_id]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_item = jr.new("GDShopDialog$Item", [l_id, l_title, l_description, l_price, l_icon, l_category])
            jr.call(jr.get_field(this, "items"), "add_1", [l_item])
            jr.call(jr.get_field(this, "byId"), "put_2", [l_id, l_item])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "groups"), "contains_1", [l_category]))) {
            True -> {
            jr.call(jr.get_field(this, "groups"), "add_1", [l_category])
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m37__equip(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
        case jr.truth(case jr.truth(jr.get_field(l_item, "equip")) { True -> jr.gt(jr.get_field(l_item, "level"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_field(this, "equipped"), "put_2", [jr.get_field(l_item, "category"), jr.get_field(l_item, "id")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m38__save(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_data = jr.new("JSONObject", [])
        jr.for_each("", jr.get_field(this, "items"), fn(l_item) { {
            case jr.truth(jr.le(jr.get_field(l_item, "level"), jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_state = jr.new("JSONObject", [])
            jr.call(l_state, "put_2", [jr.JStr("level"), jr.get_field(l_item, "level")])
            jr.call(l_state, "put_2", [jr.JStr("equipped"), jr.call(jr.get_field(l_item, "id"), "equals_1", [jr.call(this, "equipped_1", [jr.get_field(l_item, "category")])])])
            jr.call(l_data, "put_2", [jr.get_field(l_item, "id"), l_state])
            Nil
        } })
    jr.call(l_data, "toString_0", [])
}

fn c1_m39__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_saved] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_saved, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_data = jr.new("JSONObject", [l_saved])
            jr.for_each("", jr.get_field(this, "items"), fn(l_item) { {
            case jr.truth(jr.not(jr.call(l_data, "has_1", [jr.get_field(l_item, "id")]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_fields = jr.call(l_data, "getJSONObject_1", [jr.get_field(l_item, "id")])
            jr.set_field(l_item, "level", jr.call_static("Math", "max_2", [jr.JInt(0), jr.call(l_fields, "getInt_1", [jr.JStr("level")])]))
            case jr.truth(jr.call(l_fields, "getBoolean_1", [jr.JStr("equipped")])) {
                True -> {
                jr.call(this, "equip_1", [l_item])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.JNull
    })
}

fn c1_m40__open(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
        jr.set_field(this, "page", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "offset", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "bought", jr.JStr(""))
        jr.set_field(this, "failure", jr.JStr(""))
        jr.set_field(this, "last", jr.as_j(l_frame))
        jr.set_field(this, "closed", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.call(l_layer, "setVisible_1", [jr.JBool(True)])
    jr.JNull
}

fn c1_m41__spendtokens(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
    jr.method(fn() {
            case jr.truth(jr.get_field(l_item, "locked")) {
            True -> {
            jr.set_field(this, "failure", jr.JStr("Locked"))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_item, "maxed_0", [])) {
            True -> {
            case jr.truth(jr.get_field(l_item, "equip")) {
                True -> {
                jr.call(this, "equip_1", [l_item])
                Nil
            }
                False -> {
                jr.set_field(this, "failure", jr.JStr("MaxLevel"))
                Nil
            }
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_funds = jr.as_i(jr.call(this, "money_1", [jr.get_field(l_item, "currency")]))
            let l_price = jr.as_i(jr.call(l_item, "price_0", []))
            case jr.truth(jr.lt(l_funds, l_price)) {
            True -> {
            jr.set_field(this, "failure", jr.JStr("NotEnoughMoney"))
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "money_2", [jr.get_field(l_item, "currency"), jr.sub(l_funds, l_price)])
            jr.incr(fn() { jr.get_field(l_item, "level") }, fn(jv) { jr.set_field(l_item, "level", jv) }, 1, True)
            case jr.truth(jr.get_field(this, "autoEquip")) {
            True -> {
            jr.call(this, "equip_1", [l_item])
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "bought", jr.get_field(l_item, "id"))
        jr.JNull
    })
}

fn c1_m42__current(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_item] = jargs
    case jr.truth(jr.call(jr.get_field(this, "groups"), "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.call(jr.get_field(this, "groups"), "get_1", [jr.get_field(this, "page")]), "equals_1", [jr.get_field(l_item, "category")]) }
}

fn c1_m43__columns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.aget(jr.get_field(this, "bounds"), jr.JInt(2))]))
}

fn c1_m44__rowheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(case jr.truth(jr.gt(jr.call(this, "columns_0", []), jr.JInt(1))) { True -> jr.call_static("Math", "min_2", [jr.aget(jr.get_field(this, "bounds"), jr.JInt(8)), jr.div(jr.sub(jr.aget(jr.get_field(this, "bounds"), jr.JInt(20)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(3))), jr.JInt(2))]) False -> jr.aget(jr.get_field(this, "bounds"), jr.JInt(8)) })
}

fn c1_m45__capacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.mul(jr.call(this, "columns_0", []), jr.call_static("Math", "max_2", [jr.JInt(1), jr.div(jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(20)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(3))), jr.add(jr.call(this, "rowHeight_0", []), jr.aget(jr.get_field(this, "bounds"), jr.JInt(3))))])))
}

fn c1_m46__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(5)), jr.mul(jr.rem(l_index, jr.call(this, "columns_0", [])), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(7)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(4))))))
}

fn c1_m47__top(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(6)), jr.mul(jr.div(l_index, jr.call(this, "columns_0", [])), jr.add(jr.call(this, "rowHeight_0", []), jr.aget(jr.get_field(this, "bounds"), jr.JInt(3))))))
}

fn c1_m48__visiblecount(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_size = jr.cell(jr.as_i(jr.JInt(0)))
        jr.for_each_simple(jr.get_field(this, "items"), fn(l_item) { {
            case jr.truth(jr.call(this, "current_1", [l_item])) {
                True -> {
                jr.incr(fn() { jr.get(l_size) }, fn(jv) { jr.set(l_size, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    jr.as_i(jr.get(l_size))
}

fn c1_m49__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.get_field(this, "counter")) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "last"), jr.call(l_state, "frameIndex_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "last", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.set_field(this, "bought", jr.JStr(""))
            jr.set_field(this, "failure", jr.JStr(""))
            case jr.truth(jr.not(jr.call(l_layer, "isVisible_0", []))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_i(jr.call(l_state, "dialogCoordinate_2", [l_layer, jr.JBool(True)]))
            let l_y = jr.as_i(jr.call(l_state, "dialogCoordinate_2", [l_layer, jr.JBool(False)]))
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Escape")])) { True -> jr.JBool(True) False -> case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(13)))) { True -> jr.lt(l_x, jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(13)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(15)))) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(14))) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(14)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(16)))) False -> jr.JBool(False) } }) {
            True -> {
            jr.set_field(this, "closed", jr.as_j(jr.get_field(this, "last")))
            jr.call(l_layer, "setVisible_1", [jr.JBool(False)])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(jr.get_field(this, "groups"), "size_0", []), jr.JInt(1))) { True -> jr.ge(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(9))) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(10))) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(10)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(12)))) False -> jr.JBool(False) }) {
            True -> {
            let l_tab = jr.as_i(jr.div(jr.sub(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(9))), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(11)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(4)))))
            case jr.truth(jr.lt(l_tab, jr.call(jr.get_field(this, "groups"), "size_0", []))) {
                True -> {
                jr.set_field(this, "page", jr.as_i(l_tab))
                jr.set_field(this, "offset", jr.as_i(jr.JInt(0)))
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.call(this, "visibleCount_0", []))
            case jr.truth(jr.gt(l_size, jr.call(this, "capacity_0", []))) {
            True -> {
            let l_edge = case jr.truth(case jr.truth(jr.ge(l_x, jr.sub(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)), jr.JInt(66)))) { True -> jr.lt(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(0))) False -> jr.JBool(False) }) { True -> jr.ge(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(6))) False -> jr.JBool(False) }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Up")])) { True -> jr.JBool(True) False -> case jr.truth(l_edge) { True -> jr.lt(l_y, jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)), jr.JInt(2))) False -> jr.JBool(False) } }) {
                True -> {
                jr.set_field(this, "offset", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(this, "offset"), jr.call(this, "columns_0", []))])))
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Down")])) { True -> jr.JBool(True) False -> l_edge }) {
                True -> {
                case jr.truth(jr.lt(jr.add(jr.get_field(this, "offset"), jr.call(this, "capacity_0", [])), l_size)) {
                    True -> {
                    jr.compound(fn() { jr.get_field(this, "offset") }, fn(jv) { jr.add(jv, jr.call(this, "columns_0", [])) }, fn(jv) { jr.set_field(this, "offset", jv) })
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
            case jr.truth(case jr.truth(jr.lt(l_x, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_available = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each("", jr.get_field(this, "items"), fn(l_item) { {
            case jr.truth(jr.not(jr.call(this, "current_1", [l_item]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_index = jr.as_i(jr.sub(jr.incr(fn() { jr.get(l_available) }, fn(jv) { jr.set(l_available, jv) }, 1, True), jr.get_field(this, "offset")))
            case jr.truth(jr.lt(l_index, jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ge(l_index, jr.call(this, "capacity_0", []))) {
                True -> {
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_left = jr.as_i(jr.call(this, "left_1", [l_index]))
            let l_top = jr.as_i(jr.call(this, "top_1", [l_index]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_x, l_left)) { True -> jr.lt(l_x, jr.add(l_left, jr.aget(jr.get_field(this, "bounds"), jr.JInt(7)))) False -> jr.JBool(False) }) { True -> jr.ge(l_y, l_top) False -> jr.JBool(False) }) { True -> jr.lt(l_y, jr.add(l_top, jr.call(this, "rowHeight_0", []))) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "spendTokens_1", [l_item])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.JNull
    })
}

fn c1_m50__glyph(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_key, l_x, l_y, l_size] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_size = jr.as_i(l_size)
        case jr.truth(jr.call(jr.get_field(this, "icons"), "containsKey_1", [l_key])) {
            True -> {
            jr.call(jr.aget(jr.call(jr.get_field(this, "icons"), "get_1", [l_key]), jr.JInt(0)), "draw_6", [l_g, l_x, l_y, jr.JInt(0), l_size, l_size])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m51__paintrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_item, l_left, l_top] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
        let l_w = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(7)))
        let l_h = jr.as_i(jr.call(this, "rowHeight_0", []))
        jr.call_static("GDSettingsDialog", "box_6", [l_g, l_left, l_top, l_w, l_h, case jr.truth(jr.get_field(l_item, "locked")) { True -> jr.JInt(jr.wrap_i(0x503b54)) False -> jr.JInt(jr.wrap_i(0x283f5e)) }])
        let l_state = case jr.truth(jr.get_field(l_item, "locked")) { True -> jr.get_field(l_item, "lockReason") False -> case jr.truth(jr.call(l_item, "maxed_0", [])) { True -> case jr.truth(jr.call(jr.get_field(l_item, "id"), "equals_1", [jr.call(this, "equipped_1", [jr.get_field(l_item, "category")])])) { True -> jr.JStr("Equipped") False -> case jr.truth(jr.get_field(l_item, "equip")) { True -> jr.JStr("Equip") False -> jr.JStr("Owned") } } False -> jr.concat(jr.concat(jr.call(l_item, "price_0", []), jr.JStr(" ")), jr.get_field(l_item, "currency")) } }
        case jr.truth(jr.eq(jr.call(this, "columns_0", []), jr.JInt(1))) {
            True -> {
            jr.call(this, "glyph_5", [l_g, jr.get_field(l_item, "icon"), jr.add(l_left, jr.JInt(14)), jr.add(l_top, jr.div(jr.sub(l_h, jr.JInt(54)), jr.JInt(2))), jr.JInt(54)])
            jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.concat(jr.get_field(l_item, "title"), case jr.truth(jr.gt(jr.get_field(l_item, "max"), jr.JInt(1))) { True -> jr.concat(jr.concat(jr.concat(jr.JStr("   "), jr.get_field(l_item, "level")), jr.JStr("/")), jr.get_field(l_item, "max")) False -> jr.JStr("") }), jr.add(l_left, jr.JInt(86)), jr.add(l_top, jr.div(l_h, jr.JInt(3))), jr.JInt(jr.wrap_i(0xffffff))])
            jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.get_field(l_item, "description"), jr.add(l_left, jr.JInt(86)), jr.add(l_top, jr.div(jr.mul(jr.JInt(2), l_h), jr.JInt(3))), jr.JInt(jr.wrap_i(0x99c4ef))])
            jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.sub(jr.add(l_left, l_w), jr.JInt(177)), jr.add(l_top, jr.JInt(16)), jr.JInt(158), jr.sub(l_h, jr.JInt(32)), case jr.truth(jr.get_field(l_item, "locked")) { True -> jr.JInt(jr.wrap_i(0x7e4863)) False -> jr.JInt(jr.wrap_i(0x1b7260)) }])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, l_state, jr.sub(jr.add(l_left, l_w), jr.JInt(98)), jr.add(l_top, jr.div(l_h, jr.JInt(2)))])
            Nil
        }
            False -> {
            let l_center = jr.as_i(jr.add(l_left, jr.div(l_w, jr.JInt(2))))
            jr.call(this, "glyph_5", [l_g, jr.get_field(l_item, "icon"), jr.sub(l_center, jr.JInt(40)), jr.add(l_top, jr.JInt(22)), jr.JInt(80)])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.get_field(l_item, "title"), l_center, jr.add(l_top, jr.JInt(122))])
            jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.add(l_left, jr.JInt(8)), jr.sub(jr.add(l_top, l_h), jr.JInt(63)), jr.sub(l_w, jr.JInt(16)), jr.JInt(50), jr.JInt(jr.wrap_i(0x1b7260))])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, l_state, l_center, jr.sub(jr.add(l_top, l_h), jr.JInt(38))])
            Nil
        }
        }
    jr.JNull
}

fn c1_m52__paintnotice(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_x, l_y, l_message] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_font = jr.call(l_g, "getFont_0", [])
        let l_color = jr.as_i(jr.call(l_g, "getColor_0", []))
        jr.try_catch(fn() {
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(26)])])
            let l_w = jr.as_i(jr.add(jr.call(jr.call(l_g, "getFont_0", []), "stringWidth_1", [l_message]), jr.JInt(22)))
            jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.sub(l_x, jr.div(l_w, jr.JInt(2))), jr.sub(l_y, jr.JInt(20)), l_w, jr.JInt(40), jr.JInt(jr.wrap_i(0x18354e))])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, l_message, l_x, l_y])
            Nil
        }, [], fn() {
            jr.call(l_g, "setFont_1", [l_font])
            jr.call(l_g, "setColor_1", [l_color])
            Nil
        })
    jr.JNull
}

fn c1_m53__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_g, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_original = jr.call(l_g, "getFont_0", [])
            let l_color = jr.as_i(jr.call(l_g, "getColor_0", []))
            let l_width = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)))
            let l_height = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)))
            jr.try_catch(fn() {
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(22)])])
            case jr.truth(jr.get_field(this, "counter")) {
                True -> {
                jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.add(l_x, jr.JInt(5)), jr.add(l_y, jr.JInt(5)), jr.sub(l_width, jr.JInt(10)), jr.sub(l_height, jr.JInt(10)), jr.JInt(jr.wrap_i(0x162944))])
                jr.call(this, "glyph_5", [l_g, jr.get_field(this, "title"), jr.add(l_x, jr.JInt(13)), jr.add(l_y, jr.JInt(7)), jr.JInt(32)])
                jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.call_static("Integer", "toString_1", [jr.get_field(this, "amount")]), jr.add(l_x, jr.JInt(51)), jr.add(l_y, jr.div(l_height, jr.JInt(2))), jr.JInt(jr.wrap_i(0xffffff))])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.add(l_x, jr.JInt(15)), jr.add(l_y, jr.JInt(15)), jr.sub(l_width, jr.JInt(30)), jr.sub(l_height, jr.JInt(30)), jr.JInt(jr.wrap_i(0x18263a))])
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(30)])])
            jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.get_field(this, "title"), jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(5))), jr.add(l_y, jr.JInt(64)), jr.JInt(jr.wrap_i(0xffffff))])
            jr.call(l_g, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.JInt(22)])])
            jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.concat(jr.concat(jr.concat(jr.JStr("Coins "), jr.call(this, "money_1", [jr.JStr("Coins")])), jr.JStr("     Gems ")), jr.call(this, "money_1", [jr.JStr("Gems")])), jr.add(l_x, jr.div(l_width, jr.JInt(2))), jr.add(l_y, jr.JInt(64)), jr.JInt(jr.wrap_i(0xfadb77))])
            jr.call_static("GDSettingsDialog", "box_6", [l_g, jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(13))), jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(14))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(15)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(16)), jr.JInt(jr.wrap_i(0x9b4564))])
            jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.JStr("X"), jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(13))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(15)), jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(14))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(16)), jr.JInt(2)))])
            case jr.truth(jr.gt(jr.call(jr.get_field(this, "groups"), "size_0", []), jr.JInt(1))) {
                True -> {
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "groups"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_tab = jr.as_i(jr.add(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(9))), jr.mul(jr.get(l_i), jr.add(jr.aget(jr.get_field(this, "bounds"), jr.JInt(11)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(4))))))
                    jr.call_static("GDSettingsDialog", "box_6", [l_g, l_tab, jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(10))), jr.aget(jr.get_field(this, "bounds"), jr.JInt(11)), jr.aget(jr.get_field(this, "bounds"), jr.JInt(12)), case jr.truth(jr.eq(jr.get_field(this, "page"), jr.get(l_i))) { True -> jr.JInt(jr.wrap_i(0x3574aa)) False -> jr.JInt(jr.wrap_i(0x324763)) }])
                    jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.call(jr.get_field(this, "groups"), "get_1", [jr.get(l_i)]), jr.add(l_tab, jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(11)), jr.JInt(2))), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(10))), jr.div(jr.aget(jr.get_field(this, "bounds"), jr.JInt(12)), jr.JInt(2)))])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            let l_available = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each("", jr.get_field(this, "items"), fn(l_item) { {
                case jr.truth(jr.not(jr.call(this, "current_1", [l_item]))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_index = jr.as_i(jr.sub(jr.incr(fn() { jr.get(l_available) }, fn(jv) { jr.set(l_available, jv) }, 1, True), jr.get_field(this, "offset")))
                case jr.truth(jr.lt(l_index, jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.ge(l_index, jr.call(this, "capacity_0", []))) {
                    True -> {
                    jr.brk("")
                    Nil
                }
                    False -> Nil
                }
                jr.call(this, "paintRow_4", [l_g, l_item, jr.add(l_x, jr.call(this, "left_1", [l_index])), jr.add(l_y, jr.call(this, "top_1", [l_index]))])
                Nil
            } })
            let l_count = jr.as_i(jr.call(this, "visibleCount_0", []))
            case jr.truth(jr.gt(l_count, jr.call(this, "capacity_0", []))) {
                True -> {
                let l_edge = jr.as_i(jr.sub(jr.add(l_x, l_width), jr.JInt(61)))
                jr.call_static("GDSettingsDialog", "box_6", [l_g, l_edge, jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(6))), jr.JInt(39), jr.JInt(50), jr.JInt(jr.wrap_i(0x316eaf))])
                jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.JStr("^"), jr.add(l_edge, jr.JInt(20)), jr.add(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.JInt(6))), jr.JInt(25))])
                jr.call_static("GDSettingsDialog", "box_6", [l_g, l_edge, jr.sub(jr.add(l_y, l_height), jr.JInt(89)), jr.JInt(39), jr.JInt(50), jr.JInt(jr.wrap_i(0x316eaf))])
                jr.call_static("GDSettingsDialog", "center_4", [l_g, jr.JStr("v"), jr.add(l_edge, jr.JInt(20)), jr.sub(jr.add(l_y, l_height), jr.JInt(64))])
                jr.call_static("GDSettingsDialog", "text_5", [l_g, jr.concat(jr.concat(jr.concat(jr.concat(jr.add(jr.get_field(this, "offset"), jr.JInt(1)), jr.JStr(" - ")), jr.call_static("Math", "min_2", [l_count, jr.add(jr.get_field(this, "offset"), jr.call(this, "capacity_0", []))])), jr.JStr(" / ")), l_count), jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), jr.JInt(5))), jr.add(l_y, jr.JInt(139)), jr.JInt(jr.wrap_i(0xb5deff))])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [], fn() {
            jr.call(l_g, "setFont_1", [l_original])
            jr.call(l_g, "setColor_1", [l_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit20(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_title, l_counter, l_auto_equip, l_bounds] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "title", l_title)
        jr.set_field(this, "counter", l_counter)
        jr.set_field(this, "autoEquip", l_auto_equip)
        jr.set_field(this, "bounds", l_bounds)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDShopDialog",
        "org.allbinary.game.canvas.GDShopDialog",
        "Object",
        [],
        False,
        [#("items", jr.JNull), #("groups", jr.JNull), #("byId", jr.JNull), #("equipped", jr.JNull), #("balances", jr.JNull), #("icons", jr.JNull), #("bounds", jr.JNull), #("title", jr.JNull), #("counter", jr.JBool(False)), #("autoEquip", jr.JBool(False)), #("page", jr.JInt(0)), #("offset", jr.JInt(0)), #("amount", jr.JInt(0)), #("last", jr.JLong(0)), #("closed", jr.JLong(0)), #("bought", jr.JNull), #("failure", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("icon_2", ["String", "GDWorldImageArr"], False, c1_m21__icon), 
            jr.Method("money_1", ["String"], False, c1_m22__money), 
            jr.Method("amount_0", [], False, c1_m23__amount), 
            jr.Method("count_0", [], False, c1_m24__count), 
            jr.Method("level_1", ["String"], False, c1_m25__level), 
            jr.Method("image_1", ["String"], False, c1_m26__image), 
            jr.Method("equipped_1", ["String"], False, c1_m27__equipped), 
            jr.Method("failure_0", [], False, c1_m28__failure), 
            jr.Method("bought_0", [], False, c1_m29__bought), 
            jr.Method("closed_1", ["long"], False, c1_m30__closed), 
            jr.Method("known_1", ["String"], False, c1_m31__known), 
            jr.Method("item_1", ["String"], False, c1_m32__item), 
            jr.Method("money_2", ["String", "int"], False, c1_m33__money), 
            jr.Method("amount_1", ["int"], False, c1_m34__amount), 
            jr.Method("reset_1", ["GDGameLayer"], False, c1_m35__reset), 
            jr.Method("add_6", ["String", "String", "String", "int", "String", "String"], False, c1_m36__add), 
            jr.Method("equip_1", ["GDShopDialog$Item"], False, c1_m37__equip), 
            jr.Method("save_0", [], False, c1_m38__save), 
            jr.Method("load_1", ["String"], False, c1_m39__load), 
            jr.Method("open_2", ["GDGameLayer", "long"], False, c1_m40__open), 
            jr.Method("spendTokens_1", ["GDShopDialog$Item"], False, c1_m41__spendtokens), 
            jr.Method("current_1", ["GDShopDialog$Item"], False, c1_m42__current), 
            jr.Method("columns_0", [], False, c1_m43__columns), 
            jr.Method("rowHeight_0", [], False, c1_m44__rowheight), 
            jr.Method("capacity_0", [], False, c1_m45__capacity), 
            jr.Method("left_1", ["int"], False, c1_m46__left), 
            jr.Method("top_1", ["int"], False, c1_m47__top), 
            jr.Method("visibleCount_0", [], False, c1_m48__visiblecount), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m49__input), 
            jr.Method("glyph_5", ["Graphics", "String", "int", "int", "int"], False, c1_m50__glyph), 
            jr.Method("paintRow_4", ["Graphics", "GDShopDialog$Item", "int", "int"], False, c1_m51__paintrow), 
            jr.Method("paintNotice_4", ["Graphics", "int", "int", "String"], True, c1_m52__paintnotice), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m53__paint), 
            jr.Method("jinit_4", ["String", "boolean", "boolean", "intArr"], False, c1_jinit20)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDShopDialog$Item

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "currency", jr.JStr("Coins"))
    jr.set_field(this, "lockReason", jr.JStr(""))
    jr.set_field(this, "multiplier", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "max", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m15__price(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.to_i(jr.call_static("Math", "min_2", [jr.get_static("Integer", "MAX_VALUE"), jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "base")), jr.call_static("Math", "pow_2", [jr.get_field(this, "multiplier"), jr.get_field(this, "level")]))])])))
}

fn c2_m16__maxed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    case jr.truth(jr.gt(jr.get_field(this, "max"), jr.JInt(0))) { True -> jr.ge(jr.get_field(this, "level"), jr.get_field(this, "max")) False -> jr.JBool(False) }
}

fn c2_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_title, l_description, l_price, l_icon, l_category] = jargs
    let l_price = jr.as_i(l_price)
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "id", l_id)
            jr.set_field(this, "title", l_title)
            jr.set_field(this, "description", l_description)
            jr.set_field(this, "base", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_price])))
            jr.set_field(this, "icon", l_icon)
            jr.set_field(this, "category", l_category)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDShopDialog$Item",
        "org.allbinary.game.canvas.GDShopDialog$Item",
        "Object",
        [],
        False,
        [#("id", jr.JNull), #("title", jr.JNull), #("description", jr.JNull), #("icon", jr.JNull), #("category", jr.JNull), #("base", jr.JInt(0)), #("currency", jr.JNull), #("lockReason", jr.JNull), #("multiplier", jr.JDouble(0.0)), #("level", jr.JInt(0)), #("max", jr.JInt(0)), #("equip", jr.JBool(False)), #("locked", jr.JBool(False))],
        [],
        [
            jr.Method("price_0", [], False, c2_m15__price), 
            jr.Method("maxed_0", [], False, c2_m16__maxed), 
            jr.Method("jinit_6", ["String", "String", "String", "int", "String", "String"], False, c2_jinit14)],
        c2_jfields,
        c2_jclinit,
    )
}

