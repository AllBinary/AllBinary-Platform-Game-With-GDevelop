// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTitleMenu

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "clicked", jr.JStr(""))
    jr.set_field(this, "lastFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDTitleMenu", "EMPTY", jr.new("GDTitleMenu", [jr.JBool(False), jr.JBool(False), jr.new_array("L", 1, [jr.JInt(0)]), jr.new_array("I", 1, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m14__clicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "clicked")
}

fn c1_m15__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_step] = jargs
    let l_step = jr.as_i(l_step)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "names"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.set_field(this, "selected", jr.as_i(jr.rem(jr.add(jr.add(jr.get_field(this, "selected"), l_step), jr.alen(jr.get_field(this, "names"))), jr.alen(jr.get_field(this, "names")))))
            case jr.truth(jr.not(jr.aget(jr.get_field(this, "disabled"), jr.get_field(this, "selected")))) {
                True -> {
                jr.brk("")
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

fn c1_m16__enable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_enabled] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "names"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.call(jr.aget(jr.get_field(this, "names"), jr.get(l_i)), "equals_1", [l_name])) {
                True -> {
                jr.aset(jr.get_field(this, "disabled"), jr.get(l_i), jr.not(l_enabled))
                case jr.truth(case jr.truth(jr.not(l_enabled)) { True -> jr.eq(jr.get_field(this, "selected"), jr.get(l_i)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(this, "move_1", [jr.JInt(1)])
                    Nil
                }
                    False -> Nil
                }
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

fn c1_m17__show(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer, l_visible] = jargs
        case jr.truth(jr.not(jr.get_field(this, "initialized"))) {
            True -> {
            jr.set_field(this, "initialVisibility", l_visible)
            jr.set_field(this, "initialized", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.call(l_layer, "setVisible_1", [l_visible])
        jr.set_field(this, "clicked", jr.JStr(""))
        jr.set_field(this, "focused", jr.JBool(False))
        jr.set_field(this, "selected", jr.as_i(jr.JInt(0)))
        case jr.truth(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "disabled")), jr.JInt(0))) { True -> jr.aget(jr.get_field(this, "disabled"), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(this, "move_1", [jr.JInt(1)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m18__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        jr.set_field(this, "lastFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "disabled"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "disabled"), jr.get(l_i), jr.JBool(False))
            Nil
        })
            Nil
        }
        jr.call(this, "show_2", [l_layer, jr.get_field(this, "initialVisibility")])
    jr.JNull
}

fn c1_m19__input(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.not(jr.call(l_layer, "isVisible_0", []))) { True -> jr.JBool(True) False -> jr.eq(jr.alen(jr.get_field(this, "names")), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "lastFrame"), jr.call(l_state, "frameIndex_0", []))) {
            True -> {
            jr.ret(jr.not(jr.call(jr.get_field(this, "clicked"), "isEmpty_0", [])))
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "lastFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            jr.set_field(this, "clicked", jr.JStr(""))
            let l_hit = jr.as_i(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]))
            case jr.truth(case jr.truth(jr.ge(l_hit, jr.JInt(0))) { True -> jr.not(jr.aget(jr.get_field(this, "disabled"), l_hit)) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "selected", jr.as_i(l_hit))
            jr.set_field(this, "focused", jr.JBool(True))
            jr.set_field(this, "clicked", jr.aget(jr.get_field(this, "names"), l_hit))
            Nil
        }
            False -> case jr.truth(jr.get_field(this, "keyboard")) {
            True -> {
            let l_next = case jr.truth(jr.call(l_state, "justPressed_1", [case jr.truth(jr.get_field(this, "horizontal")) { True -> jr.JStr("Right") False -> jr.JStr("Down") }])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [case jr.truth(jr.get_field(this, "horizontal")) { True -> jr.JStr("d") False -> jr.JStr("s") }]) }
            let l_previous = case jr.truth(jr.call(l_state, "justPressed_1", [case jr.truth(jr.get_field(this, "horizontal")) { True -> jr.JStr("Left") False -> jr.JStr("Up") }])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [case jr.truth(jr.get_field(this, "horizontal")) { True -> jr.JStr("a") False -> jr.JStr("w") }]) }
            case jr.truth(case jr.truth(l_next) { True -> jr.JBool(True) False -> l_previous }) {
                True -> {
                jr.call(this, "move_1", [case jr.truth(l_next) { True -> jr.JInt(1) False -> jr.JInt(-1) }])
                jr.set_field(this, "focused", jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(jr.not(jr.aget(jr.get_field(this, "disabled"), jr.get_field(this, "selected")))) { True -> case jr.truth(jr.call(l_state, "justPressed_1", [jr.JStr("Return")])) { True -> jr.JBool(True) False -> jr.call(l_state, "justPressed_1", [jr.JStr("Space")]) } False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(this, "clicked", jr.aget(jr.get_field(this, "names"), jr.get_field(this, "selected")))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        }
            jr.ret(jr.not(jr.call(jr.get_field(this, "clicked"), "isEmpty_0", [])))
        jr.JNull
    })
}

fn c1_m20__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "names"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_index = jr.as_i(jr.add(jr.JInt(2), jr.mul(jr.JInt(4), jr.get(l_i))))
            let l_left = jr.as_i(jr.add(l_x, jr.aget(jr.get_field(this, "bounds"), l_index)))
            let l_top = jr.as_i(jr.add(l_y, jr.aget(jr.get_field(this, "bounds"), jr.add(l_index, jr.JInt(1)))))
            let l_width = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_index, jr.JInt(2))))
            let l_height = jr.as_i(jr.aget(jr.get_field(this, "bounds"), jr.add(l_index, jr.JInt(3))))
            case jr.truth(jr.aget(jr.get_field(this, "disabled"), jr.get(l_i))) {
                True -> {
                jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0x393939))])
                {
                    let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_row), l_height) }, fn() { jr.compound(fn() { jr.get(l_row) }, fn(jv) { jr.add(jv, jr.JInt(3)) }, fn(jv) { jr.set(l_row, jv) }) Nil }, fn() {
                    jr.call(l_graphics, "fillRect_4", [l_left, jr.add(l_top, jr.get(l_row)), l_width, jr.JInt(1)])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.get_field(this, "focused")) { True -> jr.eq(jr.get(l_i), jr.get_field(this, "selected")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0xffffff))])
                jr.call(l_graphics, "drawRect_4", [jr.sub(l_left, jr.JInt(2)), jr.sub(l_top, jr.JInt(2)), jr.add(l_width, jr.JInt(3)), jr.add(l_height, jr.JInt(3))])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_horizontal, l_keyboard, l_names, l_bounds] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "horizontal", l_horizontal)
        jr.set_field(this, "keyboard", l_keyboard)
        jr.set_field(this, "names", l_names)
        jr.set_field(this, "disabled", jr.new_array("Z", 1, [jr.alen(l_names)]))
        jr.set_field(this, "bounds", l_bounds)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTitleMenu",
        "org.allbinary.game.canvas.GDTitleMenu",
        "Object",
        [],
        False,
        [#("horizontal", jr.JBool(False)), #("keyboard", jr.JBool(False)), #("names", jr.JNull), #("disabled", jr.JNull), #("bounds", jr.JNull), #("selected", jr.JInt(0)), #("clicked", jr.JNull), #("lastFrame", jr.JLong(0)), #("focused", jr.JBool(False)), #("initialized", jr.JBool(False)), #("initialVisibility", jr.JBool(False))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("clicked_0", [], False, c1_m14__clicked), 
            jr.Method("move_1", ["int"], False, c1_m15__move), 
            jr.Method("enable_2", ["String", "boolean"], False, c1_m16__enable), 
            jr.Method("show_2", ["GDGameLayer", "boolean"], False, c1_m17__show), 
            jr.Method("reset_1", ["GDGameLayer"], False, c1_m18__reset), 
            jr.Method("input_2", ["GDInstructionState", "GDGameLayer"], False, c1_m19__input), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m20__paint), 
            jr.Method("jinit_4", ["boolean", "boolean", "StringArr", "intArr"], False, c1_jinit13)],
        c1_jfields,
        c1_jclinit,
    )
}

