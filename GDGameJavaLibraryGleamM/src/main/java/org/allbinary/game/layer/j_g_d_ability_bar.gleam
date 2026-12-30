// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDAbilityBar

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "slots", jr.new("ArrayList", []))
    jr.set_field(this, "icons", jr.new("ArrayList", []))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDAbilityBar", "EMPTY", jr.new("GDAbilityBar", []))
    jr.JNull
}

fn c1_m18__slot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.method(fn() {
            jr.for_each_simple(jr.get_field(this, "slots"), fn(l_slot) { {
            case jr.truth(jr.call(jr.get_field(l_slot, "id"), "equals_1", [l_id])) {
                True -> {
                jr.ret(l_slot)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unknown ability "), l_id)]))
        jr.JNull
    })
}

fn c1_m19__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_name, l_icon, l_key, l_seconds, l_maximum] = jargs
    let l_seconds = jr.as_d(l_seconds)
    let l_maximum = jr.as_i(l_maximum)
        case jr.truth(jr.eq(this, jr.get_static("GDAbilityBar", "EMPTY"))) {
            True -> {
            jr.throw(jr.new("IllegalStateException", [jr.JStr("Uninitialized ability bar")]))
            Nil
        }
            False -> Nil
        }
        let l_found = jr.cell(jr.JBool(False))
        jr.for_each("", jr.get_field(this, "slots"), fn(l_existing) { {
            case jr.truth(jr.call(jr.get_field(l_existing, "id"), "equals_1", [l_id])) {
                True -> {
                jr.set(l_found, jr.JBool(True))
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        let l_slot = case jr.truth(jr.get(l_found)) { True -> jr.call(this, "slot_1", [l_id]) False -> jr.new("GDAbilityBar$Slot", []) }
        jr.set_field(l_slot, "id", l_id)
        jr.set_field(l_slot, "name", l_name)
        jr.set_field(l_slot, "key", l_key)
        jr.set_field(l_slot, "icon", jr.call(jr.get_field(this, "icons"), "indexOf_1", [l_icon]))
        case jr.truth(jr.lt(jr.get_field(l_slot, "icon"), jr.JInt(0))) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Missing ability icon "), l_icon)]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(l_slot, "interval", jr.call_static("Math", "max_2", [jr.JLong(0), jr.call_static("Math", "round_1", [jr.mul(l_seconds, jr.JDouble(1000.0))])]))
        jr.set_field(l_slot, "maximum", jr.call_static("Math", "max_2", [jr.JInt(0), l_maximum]))
        jr.call(l_slot, "reset_0", [])
        case jr.truth(jr.not(jr.get(l_found))) {
            True -> {
            jr.call(jr.get_field(this, "slots"), "add_1", [l_slot])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m20__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.for_each_simple(jr.get_field(this, "slots"), fn(l_item) { {
            jr.call(l_item, "reset_0", [])
            Nil
        } })
    jr.JNull
}

fn c1_m21__lock(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_locked] = jargs
        jr.set_field(jr.call(this, "slot_1", [l_id]), "locked", l_locked)
    jr.JNull
}

fn c1_m22__highlight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_active] = jargs
        jr.set_field(jr.call(this, "slot_1", [l_id]), "highlighted", l_active)
    jr.JNull
}

fn c1_m23__triggered(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.get_field(jr.call(this, "slot_1", [l_id]), "triggered")
}

fn c1_m24__locked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.get_field(jr.call(this, "slot_1", [l_id]), "locked")
}

fn c1_m25__charges(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.as_i(jr.get_field(jr.call(this, "slot_1", [l_id]), "charges"))
}

fn c1_m26__count(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call(jr.get_field(this, "slots"), "size_0", []))
}

fn c1_m27__key(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.get_field(jr.call(jr.get_field(this, "slots"), "get_1", [l_index]), "key")
}

fn c1_m28__keys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "useKeys")
}

fn c1_m29__remaining(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id] = jargs
    jr.as_j(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(jr.call(this, "slot_1", [l_id]), "deadline"), jr.get_field(this, "time"))]))
}

fn c1_m30__begin(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
        jr.set_field(this, "time", jr.as_j(l_now))
        jr.for_each_simple(jr.get_field(this, "slots"), fn(l_item) { {
            jr.call(l_item, "advance_1", [l_now])
            Nil
        } })
    jr.JNull
}

fn c1_m31__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_held, l_pressed] = jargs
    let l_index = jr.as_i(l_index)
        let l_slot = jr.call(jr.get_field(this, "slots"), "get_1", [l_index])
        case jr.truth(case jr.truth(l_pressed) { True -> jr.JBool(True) False -> case jr.truth(l_held) { True -> jr.not(jr.get_field(l_slot, "held")) False -> jr.JBool(False) } }) {
            True -> {
            jr.call(l_slot, "trigger_1", [jr.get_field(this, "time")])
            Nil
        }
            False -> Nil
        }
        jr.set_field(l_slot, "held", l_held)
    jr.JNull
}

fn c1_m32__at(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "slots"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_dx = jr.as_i(jr.sub(jr.sub(l_x, jr.get_field(this, "startX")), jr.mul(jr.get(l_index), jr.get_field(this, "stepX"))))
            let l_dy = jr.as_i(jr.sub(jr.sub(l_y, jr.get_field(this, "startY")), jr.mul(jr.get(l_index), jr.get_field(this, "stepY"))))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(l_dx, jr.JInt(0))) { True -> jr.lt(l_dx, jr.get_field(this, "size")) False -> jr.JBool(False) }) { True -> jr.ge(l_dy, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(l_dy, jr.get_field(this, "size")) False -> jr.JBool(False) }) {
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

fn c1_m33__click(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2] = jargs
    let l_x1 = jr.as_i(l_x1)
    let l_y1 = jr.as_i(l_y1)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        let l_index = jr.as_i(jr.call(this, "at_2", [l_x1, l_y1]))
        case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.eq(l_index, jr.call(this, "at_2", [l_x2, l_y2])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.call(jr.get_field(this, "slots"), "get_1", [l_index]), "trigger_1", [jr.get_field(this, "time")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m34__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_index, l_x, l_y, l_rows] = jargs
    let l_index = jr.as_i(l_index)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_rows = jr.as_i(l_rows)
        let l_start = jr.as_i(jr.sub(jr.get_field(this, "size"), l_rows))
        case jr.truth(jr.gt(l_rows, jr.JInt(0))) {
            True -> {
            let l_offset = jr.as_i(jr.add(jr.mul(jr.add(jr.add(jr.get_field(this, "height"), jr.mul(jr.div(l_index, jr.JInt(4)), jr.get_field(this, "size"))), l_start), jr.get_field(this, "stride")), jr.mul(jr.rem(l_index, jr.JInt(4)), jr.get_field(this, "size"))))
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), l_offset, jr.get_field(this, "stride"), l_x, jr.add(l_y, l_start), jr.get_field(this, "size"), l_rows, jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m35__label(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_value, l_kind, l_x, l_y] = jargs
    let l_kind = jr.as_i(l_kind)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_first = jr.as_i(jr.add(jr.get_field(this, "height"), jr.mul(jr.get_field(this, "size"), jr.div(jr.add(jr.call(jr.get_field(this, "icons"), "size_0", []), jr.JInt(6)), jr.JInt(4)))))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_value, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_glyph = jr.as_i(jr.call(jr.JStr("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"), "indexOf_1", [jr.call_static("Character", "toUpperCase_1", [jr.call(l_value, "charAt_1", [jr.get(l_i)])])]))
            case jr.truth(jr.lt(l_glyph, jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_offset = jr.as_i(jr.add(jr.mul(jr.add(l_first, jr.mul(jr.add(l_kind, jr.div(l_glyph, jr.JInt(10))), jr.JInt(30))), jr.get_field(this, "stride")), jr.mul(jr.rem(l_glyph, jr.JInt(10)), jr.JInt(28))))
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), l_offset, jr.get_field(this, "stride"), jr.add(l_x, jr.mul(jr.get(l_i), jr.JInt(16))), l_y, jr.JInt(28), jr.JInt(30), jr.JBool(True)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m36__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "stride"), l_x, l_y, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(jr.get_field(this, "slots"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_slot = jr.call(jr.get_field(this, "slots"), "get_1", [jr.get(l_index)])
            let l_left = jr.as_i(jr.add(jr.add(l_x, jr.get_field(this, "startX")), jr.mul(jr.get(l_index), jr.get_field(this, "stepX"))))
            let l_top = jr.as_i(jr.add(jr.add(l_y, jr.get_field(this, "startY")), jr.mul(jr.get(l_index), jr.get_field(this, "stepY"))))
            jr.call(this, "draw_5", [l_graphics, jr.get_field(l_slot, "icon"), l_left, l_top, jr.get_field(this, "size")])
            case jr.truth(jr.get_field(l_slot, "highlighted")) {
                True -> {
                jr.call(this, "draw_5", [l_graphics, jr.add(jr.call(jr.get_field(this, "icons"), "size_0", []), jr.JInt(1)), l_left, l_top, jr.get_field(this, "size")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.get_field(l_slot, "locked")) {
                True -> {
                jr.call(this, "draw_5", [l_graphics, jr.call(jr.get_field(this, "icons"), "size_0", []), l_left, l_top, jr.get_field(this, "size")])
                Nil
            }
                False -> Nil
            }
            let l_remaining = jr.as_j(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(l_slot, "deadline"), jr.get_field(this, "time"))]))
            case jr.truth(case jr.truth(jr.gt(l_remaining, jr.JLong(0))) { True -> jr.gt(jr.get_field(l_slot, "interval"), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(this, "draw_5", [l_graphics, jr.add(jr.call(jr.get_field(this, "icons"), "size_0", []), jr.JInt(2)), l_left, l_top, jr.to_i(jr.call_static("Math", "min_2", [jr.get_field(this, "size"), jr.div(jr.mul(l_remaining, jr.to_j(jr.get_field(this, "size"))), jr.get_field(l_slot, "interval"))]))])
                jr.call(this, "label_5", [l_graphics, jr.call_static("Long", "toString_1", [jr.div(jr.add(l_remaining, jr.JLong(999)), jr.JLong(1000))]), jr.JInt(5), jr.sub(jr.add(l_left, jr.div(jr.get_field(this, "size"), jr.JInt(2))), jr.JInt(14)), jr.sub(jr.add(l_top, jr.div(jr.get_field(this, "size"), jr.JInt(2))), jr.JInt(12))])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.get_field(this, "useKeys")) {
                True -> {
                jr.call(this, "label_5", [l_graphics, jr.get_field(l_slot, "key"), jr.JInt(0), l_left, jr.sub(l_top, jr.JInt(3))])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.gt(jr.get_field(l_slot, "maximum"), jr.JInt(0))) {
                True -> {
                jr.call(this, "label_5", [l_graphics, jr.call_static("Integer", "toString_1", [jr.get_field(l_slot, "charges")]), jr.JInt(4), jr.sub(jr.add(l_left, jr.get_field(this, "size")), jr.JInt(29)), jr.sub(jr.add(l_top, jr.get_field(this, "size")), jr.JInt(31))])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit17(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_atlas, l_names, l_width, l_height, l_x, l_y, l_size, l_spacing, l_vertical, l_keys] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_size = jr.as_i(l_size)
    let l_spacing = jr.as_i(l_spacing)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "startX", jr.as_i(l_x))
        jr.set_field(this, "startY", jr.as_i(l_y))
        jr.set_field(this, "size", jr.as_i(l_size))
        jr.set_field(this, "stepX", jr.as_i(case jr.truth(l_vertical) { True -> jr.JInt(0) False -> jr.add(l_size, l_spacing) }))
        jr.set_field(this, "stepY", jr.as_i(case jr.truth(l_vertical) { True -> jr.add(l_size, l_spacing) False -> jr.JInt(0) }))
        jr.set_field(this, "useKeys", l_keys)
        jr.for_each_simple(jr.call(l_names, "split_1", [jr.JStr(",")]), fn(l_icon) { {
            jr.call(jr.get_field(this, "icons"), "add_1", [l_icon])
            Nil
        } })
        let l_image = jr.call_static("GDWorldImage", "load_1", [l_atlas])
        jr.set_field(this, "stride", jr.as_i(jr.call(l_image, "getWidth_0", [])))
        jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "stride"), jr.call(l_image, "getHeight_0", []))]))
        jr.call(l_image, "getRGB_7", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "stride"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "stride"), jr.call(l_image, "getHeight_0", [])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAbilityBar",
        "org.allbinary.game.layer.GDAbilityBar",
        "Object",
        [],
        False,
        [#("slots", jr.JNull), #("icons", jr.JNull), #("startX", jr.JInt(0)), #("startY", jr.JInt(0)), #("stepX", jr.JInt(0)), #("stepY", jr.JInt(0)), #("size", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("stride", jr.JInt(0)), #("pixels", jr.JNull), #("useKeys", jr.JBool(False)), #("time", jr.JLong(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("slot_1", ["String"], False, c1_m18__slot), 
            jr.Method("add_6", ["String", "String", "String", "String", "double", "int"], False, c1_m19__add), 
            jr.Method("reset_0", [], False, c1_m20__reset), 
            jr.Method("lock_2", ["String", "boolean"], False, c1_m21__lock), 
            jr.Method("highlight_2", ["String", "boolean"], False, c1_m22__highlight), 
            jr.Method("triggered_1", ["String"], False, c1_m23__triggered), 
            jr.Method("locked_1", ["String"], False, c1_m24__locked), 
            jr.Method("charges_1", ["String"], False, c1_m25__charges), 
            jr.Method("count_0", [], False, c1_m26__count), 
            jr.Method("key_1", ["int"], False, c1_m27__key), 
            jr.Method("keys_0", [], False, c1_m28__keys), 
            jr.Method("remaining_1", ["String"], False, c1_m29__remaining), 
            jr.Method("begin_1", ["long"], False, c1_m30__begin), 
            jr.Method("input_3", ["int", "boolean", "boolean"], False, c1_m31__input), 
            jr.Method("at_2", ["int", "int"], False, c1_m32__at), 
            jr.Method("click_4", ["int", "int", "int", "int"], False, c1_m33__click), 
            jr.Method("draw_5", ["Graphics", "int", "int", "int", "int"], False, c1_m34__draw), 
            jr.Method("label_5", ["Graphics", "String", "int", "int", "int"], False, c1_m35__label), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m36__paint), 
            jr.Method("jinit_0", [], False, c1_jinit16), 
            jr.Method("jinit_10", ["String", "String", "int", "int", "int", "int", "int", "int", "boolean", "boolean"], False, c1_jinit17)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDAbilityBar$Slot

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "id", jr.JStr(""))
    jr.set_field(this, "name", jr.JStr(""))
    jr.set_field(this, "key", jr.JStr(""))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m13__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
            jr.set_field(this, "deadline", jr.as_j(jr.JLong(0)))
            jr.set_field(this, "charges", jr.as_i(jr.get_field(this, "maximum")))
    jr.JNull
}

fn c2_m14__advance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                jr.set_field(this, "triggered", jr.JBool(False))
                case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "deadline"), jr.JLong(0))) { True -> jr.JBool(True) False -> jr.gt(jr.get_field(this, "deadline"), l_now) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "maximum"), jr.JInt(0))) { True -> jr.lt(jr.get_field(this, "charges"), jr.get_field(this, "maximum")) False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get_field(this, "charges") }, fn(jv) { jr.set_field(this, "charges", jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "deadline", jr.as_j(case jr.truth(jr.lt(jr.get_field(this, "charges"), jr.get_field(this, "maximum"))) { True -> jr.add(l_now, jr.get_field(this, "interval")) False -> jr.JInt(0) }))
        jr.JNull
    })
}

fn c2_m15__trigger(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now] = jargs
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
                case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "locked")) { True -> jr.JBool(True) False -> jr.get_field(this, "triggered") }) { True -> jr.JBool(True) False -> case jr.truth(jr.eq(jr.get_field(this, "maximum"), jr.JInt(0))) { True -> jr.gt(jr.get_field(this, "deadline"), l_now) False -> jr.eq(jr.get_field(this, "charges"), jr.JInt(0)) } }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.gt(jr.get_field(this, "maximum"), jr.JInt(0))) {
                True -> {
                jr.incr(fn() { jr.get_field(this, "charges") }, fn(jv) { jr.set_field(this, "charges", jv) }, -1, True)
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "interval"), jr.JLong(0))) { True -> jr.eq(jr.get_field(this, "deadline"), jr.JLong(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(this, "deadline", jr.as_j(jr.add(l_now, jr.get_field(this, "interval"))))
                Nil
            }
                False -> Nil
            }
                jr.set_field(this, "triggered", jr.JBool(True))
        jr.JNull
    })
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDAbilityBar$Slot",
        "org.allbinary.game.layer.GDAbilityBar$Slot",
        "Object",
        [],
        False,
        [#("id", jr.JNull), #("name", jr.JNull), #("key", jr.JNull), #("icon", jr.JInt(0)), #("interval", jr.JLong(0)), #("deadline", jr.JLong(0)), #("maximum", jr.JInt(0)), #("charges", jr.JInt(0)), #("locked", jr.JBool(False)), #("highlighted", jr.JBool(False)), #("triggered", jr.JBool(False)), #("held", jr.JBool(False))],
        [],
        [
            jr.Method("reset_0", [], False, c2_m13__reset), 
            jr.Method("advance_1", ["long"], False, c2_m14__advance), 
            jr.Method("trigger_1", ["long"], False, c2_m15__trigger), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

