// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDWeaponHud

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "slots", jr.new("ArrayList", []))
    jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(2)]))
    jr.set_field(this, "changedFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "lastInput", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDWeaponHud", "EMPTY", jr.new("GDWeaponHud", [jr.JInt(0), jr.JInt(0), jr.JBool(False)]))
    jr.JNull
}

fn c1_m22__setslot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_name, l_magazine, l_capacity, l_reserve, l_locked] = jargs
    let l_index = jr.as_i(l_index)
    let l_magazine = jr.as_i(l_magazine)
    let l_capacity = jr.as_i(l_capacity)
    let l_reserve = jr.as_i(l_reserve)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.lt(l_index, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.gt(l_index, jr.JInt(64)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.while_simple(fn() { jr.lt(jr.call(jr.get_field(this, "slots"), "size_0", []), l_index) }, fn() {
            jr.call(jr.get_field(this, "slots"), "add_1", [jr.new("GDWeaponHud$Slot", [])])
            Nil
        })
            let l_slot = jr.call(jr.get_field(this, "slots"), "get_1", [jr.sub(l_index, jr.JInt(1))])
            jr.set_field(l_slot, "name", l_name)
            jr.set_field(l_slot, "locked", l_locked)
            jr.call_static("GDWeaponHud", "ammo_4", [l_slot, l_magazine, l_capacity, l_reserve])
            case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "selected"), jr.JInt(0))) { True -> jr.not(l_locked) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "selected", jr.as_i(l_index))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.add(jr.JInt(2), jr.mul(jr.call(jr.get_field(this, "slots"), "size_0", []), jr.JInt(4)))]))
            let l_step = jr.as_i(jr.div(jr.get_field(this, "width"), jr.call(jr.get_field(this, "slots"), "size_0", [])))
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "slots"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_at = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
            jr.aset(jr.get_field(this, "bounds"), l_at, jr.as_i(jr.mul(l_step, jr.get(l_i))))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(1)), jr.as_i(jr.div(jr.mul(jr.get_field(this, "height"), jr.JInt(2)), jr.JInt(3))))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(2)), jr.as_i(jr.sub(l_step, jr.JInt(2))))
            jr.aset(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(3)), jr.as_i(jr.div(jr.get_field(this, "height"), jr.JInt(3))))
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m23__ammo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_slot, l_magazine, l_capacity, l_reserve] = jargs
    let l_magazine = jr.as_i(l_magazine)
    let l_capacity = jr.as_i(l_capacity)
    let l_reserve = jr.as_i(l_reserve)
        jr.set_field(l_slot, "capacity", jr.call_static("Math", "max_2", [jr.JInt(1), l_capacity]))
        jr.set_field(l_slot, "magazine", jr.call_static("Math", "min_2", [jr.get_field(l_slot, "capacity"), l_magazine]))
        jr.set_field(l_slot, "reserve", l_reserve)
    jr.JNull
}

fn c1_m24__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index, l_frame] = jargs
    let l_index = jr.as_i(l_index)
    let l_frame = jr.as_j(l_frame)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_index, jr.JInt(1))) { True -> jr.JBool(True) False -> jr.gt(l_index, jr.call(jr.get_field(this, "slots"), "size_0", [])) }) { True -> jr.JBool(True) False -> jr.eq(jr.get_field(this, "selected"), l_index) }) { True -> jr.JBool(True) False -> jr.get_field(jr.call(jr.get_field(this, "slots"), "get_1", [jr.sub(l_index, jr.JInt(1))]), "locked") }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "selected", jr.as_i(l_index))
            jr.set_field(this, "changedFrame", jr.as_j(l_frame))
        jr.JNull
    })
}

fn c1_m25__selected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "selected"))
}

fn c1_m26__changed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
        let l_frame = jr.as_j(jr.call(l_state, "frameIndex_0", []))
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "lastInput"), l_frame)) { True -> jr.call(l_state, "layerVisible_1", [jr.get_field(jr.get_field(l_layer, "gdObject"), "gdLayerName")]) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "lastInput", jr.as_j(l_frame))
            let l_hit = jr.as_i(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]))
            case jr.truth(jr.ge(l_hit, jr.JInt(0))) {
                True -> {
                jr.call(this, "select_2", [jr.add(l_hit, jr.JInt(1)), l_frame])
                Nil
            }
                False -> case jr.truth(jr.get_field(this, "hotkeys")) {
                True -> {
                case jr.truth(case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("q")])) { True -> jr.not(jr.call(jr.get_field(this, "slots"), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "select_2", [jr.add(jr.rem(jr.get_field(this, "selected"), jr.call(jr.get_field(this, "slots"), "size_0", [])), jr.JInt(1)), l_frame])
                    Nil
                }
                    False -> Nil
                }
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(1)))
                    jr.for_simple(fn() { jr.le(jr.get(l_i), jr.call(jr.get_field(this, "slots"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.call(l_state, "justPressed_1", [jr.concat(jr.JStr("Num"), jr.get(l_i))])) {
                        True -> {
                        jr.call(this, "select_2", [jr.get(l_i), l_frame])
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
            }
            Nil
        }
            False -> Nil
        }
    jr.eq(jr.get_field(this, "changedFrame"), l_frame)
}

fn c1_m27__ammo(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_magazine, l_capacity, l_reserve] = jargs
    let l_magazine = jr.as_i(l_magazine)
    let l_capacity = jr.as_i(l_capacity)
    let l_reserve = jr.as_i(l_reserve)
        case jr.truth(jr.gt(jr.get_field(this, "selected"), jr.JInt(0))) {
            True -> {
            jr.call_static("GDWeaponHud", "ammo_4", [jr.call(jr.get_field(this, "slots"), "get_1", [jr.sub(jr.get_field(this, "selected"), jr.JInt(1))]), l_magazine, l_capacity, l_reserve])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m28__reload(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_remaining, l_duration] = jargs
    let l_remaining = jr.as_d(l_remaining)
    let l_duration = jr.as_d(l_duration)
        jr.set_field(this, "remaining", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), l_remaining])))
        jr.set_field(this, "duration", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(0), l_duration])))
    jr.JNull
}

fn c1_m29__flash(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_now, l_empty] = jargs
    let l_now = jr.as_j(l_now)
        jr.set_field(this, "flashUntil", jr.as_j(jr.add(l_now, jr.to_j(jr.get_static("GDWeaponHud", "FLASH_MILLIS")))))
        jr.set_field(this, "flashColor", jr.as_i(case jr.truth(l_empty) { True -> jr.get_static("GDWeaponHud", "LOW") False -> jr.get_static("GDWeaponHud", "TEXT") }))
    jr.JNull
}

fn c1_m30__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_now] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_now = jr.as_j(l_now)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.get_field(this, "selected"), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_slot = jr.call(jr.get_field(this, "slots"), "get_1", [jr.sub(jr.get_field(this, "selected"), jr.JInt(1))])
            let l_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            let l_accent = jr.as_i(case jr.truth(jr.lt(l_now, jr.get_field(this, "flashUntil"))) { True -> jr.get_field(this, "flashColor") False -> case jr.truth(case jr.truth(jr.ge(jr.get_field(l_slot, "magazine"), jr.JInt(0))) { True -> jr.le(jr.mul(jr.get_field(l_slot, "magazine"), jr.JInt(4)), jr.get_field(l_slot, "capacity")) False -> jr.JBool(False) }) { True -> jr.get_static("GDWeaponHud", "LOW") False -> jr.get_static("GDWeaponHud", "ACTIVE") } })
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, l_y, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.get_static("GDWeaponHud", "PANEL")])
            let l_label = case jr.truth(jr.lt(jr.get_field(l_slot, "magazine"), jr.JInt(0))) { True -> jr.JStr("Unlimited") False -> jr.concat(jr.concat(jr.get_field(l_slot, "magazine"), jr.JStr(" / ")), case jr.truth(jr.lt(jr.get_field(l_slot, "reserve"), jr.JInt(0))) { True -> jr.JStr("Unlimited") False -> jr.get_field(l_slot, "reserve") }) }
            jr.call_static("GDSettingsDialog", "text_5", [l_graphics, jr.get_field(l_slot, "name"), jr.add(l_x, jr.JInt(8)), jr.add(l_y, jr.div(jr.get_field(this, "height"), jr.JInt(6))), jr.get_static("GDWeaponHud", "TEXT")])
            jr.call_static("GDSettingsDialog", "text_5", [l_graphics, l_label, jr.add(l_x, jr.JInt(8)), jr.add(l_y, jr.div(jr.mul(jr.get_field(this, "height"), jr.JInt(2)), jr.JInt(5))), l_accent])
            let l_fill = jr.as_d(case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "remaining"), jr.JDouble(0.0))) { True -> jr.gt(jr.get_field(this, "duration"), jr.JDouble(0.0)) False -> jr.JBool(False) }) { True -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.JDouble(1.0), jr.div(jr.get_field(this, "remaining"), jr.get_field(this, "duration")))]) False -> case jr.truth(jr.lt(jr.get_field(l_slot, "magazine"), jr.JInt(0))) { True -> jr.JInt(1) False -> jr.div(jr.to_d(jr.get_field(l_slot, "magazine")), jr.get_field(l_slot, "capacity")) } })
            jr.call(l_graphics, "setColor_1", [jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_accent)])
            jr.call(l_graphics, "fillRect_4", [jr.add(l_x, jr.JInt(8)), jr.add(l_y, jr.div(jr.mul(jr.get_field(this, "height"), jr.JInt(11)), jr.JInt(20))), jr.to_i(jr.mul(jr.to_d(jr.sub(jr.get_field(this, "width"), jr.JInt(16))), l_fill)), jr.JInt(4)])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "slots"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_at = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
            let l_left = jr.as_i(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), l_at)))
            let l_top = jr.as_i(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(1)))))
            let l_w = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(2))))
            let l_h = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_at, jr.JInt(3))))
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, l_top, l_w, l_h, case jr.truth(jr.eq(jr.get_field(this, "selected"), jr.add(jr.get(l_i), jr.JInt(1)))) { True -> l_accent False -> jr.get_static("GDWeaponHud", "DISABLED") }])
            jr.call_static("GDSettingsDialog", "text_5", [l_graphics, case jr.truth(jr.get_field(jr.call(jr.get_field(this, "slots"), "get_1", [jr.get(l_i)]), "locked")) { True -> jr.JStr("-") False -> jr.call_static("Integer", "toString_1", [jr.add(jr.get(l_i), jr.JInt(1))]) }, jr.sub(jr.add(l_left, jr.div(l_w, jr.JInt(2))), jr.JInt(4)), jr.add(l_top, jr.div(l_h, jr.JInt(2))), case jr.truth(jr.eq(jr.get_field(this, "selected"), jr.add(jr.get(l_i), jr.JInt(1)))) { True -> jr.get_static("GDWeaponHud", "PANEL") False -> jr.get_static("GDWeaponHud", "TEXT") }])
            Nil
        })
            Nil
        }
            jr.call(l_graphics, "setColor_1", [l_color])
        jr.JNull
    })
}

fn c1_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_hotkeys] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "hotkeys", l_hotkeys)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDWeaponHud",
        "org.allbinary.game.canvas.GDWeaponHud",
        "Object",
        [],
        False,
        [#("slots", jr.JNull), #("hotkeys", jr.JBool(False)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("bounds", jr.JNull), #("selected", jr.JInt(0)), #("changedFrame", jr.JLong(0)), #("lastInput", jr.JLong(0)), #("flashUntil", jr.JLong(0)), #("flashColor", jr.JInt(0)), #("remaining", jr.JDouble(0.0)), #("duration", jr.JDouble(0.0))],
        [#("EMPTY", jr.JNull), #("PANEL", jr.as_i(jr.JInt(jr.wrap_i(0x142231)))), #("TEXT", jr.as_i(jr.JInt(jr.wrap_i(0xf3f6ff)))), #("ACTIVE", jr.as_i(jr.JInt(jr.wrap_i(0x52dcff)))), #("LOW", jr.as_i(jr.JInt(jr.wrap_i(0xff9455)))), #("DISABLED", jr.as_i(jr.JInt(jr.wrap_i(0x405063)))), #("FLASH_MILLIS", jr.as_i(jr.JInt(120)))],
        [
            jr.Method("setSlot_6", ["int", "String", "int", "int", "int", "boolean"], False, c1_m22__setslot), 
            jr.Method("ammo_4", ["GDWeaponHud$Slot", "int", "int", "int"], True, c1_m23__ammo), 
            jr.Method("select_2", ["int", "long"], False, c1_m24__select), 
            jr.Method("selected_0", [], False, c1_m25__selected), 
            jr.Method("changed_2", ["GDInstructionState", "GDGameLayer"], False, c1_m26__changed), 
            jr.Method("ammo_3", ["int", "int", "int"], False, c1_m27__ammo), 
            jr.Method("reload_2", ["double", "double"], False, c1_m28__reload), 
            jr.Method("flash_2", ["long", "boolean"], False, c1_m29__flash), 
            jr.Method("paint_4", ["Graphics", "int", "int", "long"], False, c1_m30__paint), 
            jr.Method("jinit_3", ["int", "int", "boolean"], False, c1_jinit21)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDWeaponHud$Slot

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "name", jr.JStr(""))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDWeaponHud$Slot",
        "org.allbinary.game.canvas.GDWeaponHud$Slot",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("magazine", jr.JInt(0)), #("capacity", jr.JInt(0)), #("reserve", jr.JInt(0)), #("locked", jr.JBool(False))],
        [],
        [
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

