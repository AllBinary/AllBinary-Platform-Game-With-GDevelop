// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRtsSelection

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "selected", jr.new("HashSet", []))
    jr.set_field(this, "preview", jr.new("HashSet", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "selected"), "clear_0", [])
        jr.call(jr.get_field(this, "preview"), "clear_0", [])
        jr.set_field(this, "dragging", jr.JBool(False))
    jr.JNull
}

fn c1_m9__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_unit, l_pending] = jargs
    jr.call(case jr.truth(l_pending) { True -> jr.get_field(this, "preview") False -> jr.get_field(this, "selected") }, "contains_1", [l_unit])
}

fn c1_m10__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_units, l_painter, l_x, l_y, l_button, l_add, l_subtract, l_color] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_color = jr.as_i(l_color)
    jr.method(fn() {
            jr.call(jr.call(l_painter, "control_0", []), "beginFrame_0", [])
            let l_pressed = jr.call(l_state, "pointerDown_1", [l_button])
            case jr.truth(case jr.truth(l_pressed) { True -> jr.not(jr.get_field(this, "dragging")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "dragging", jr.JBool(True))
            jr.set_field(this, "startX", jr.as_i(l_x))
            jr.set_field(this, "startY", jr.as_i(l_y))
            jr.set_field(this, "additive", jr.call(l_state, "held_1", [l_add]))
            jr.set_field(this, "subtractive", jr.call(l_state, "held_1", [l_subtract]))
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "additive"))) { True -> jr.not(jr.get_field(this, "subtractive")) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "selected"), "clear_0", [])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.get_field(this, "dragging"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_left = jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "startX"), l_x]))
            let l_right = jr.as_i(jr.call_static("Math", "max_2", [jr.get_field(this, "startX"), l_x]))
            let l_top = jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "startY"), l_y]))
            let l_bottom = jr.as_i(jr.call_static("Math", "max_2", [jr.get_field(this, "startY"), l_y]))
            let l_box = case jr.truth(jr.ne(l_left, l_right)) { True -> jr.ne(l_top, l_bottom) False -> jr.JBool(False) }
            case jr.truth(case jr.truth(l_pressed) { True -> l_box False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.call(l_painter, "control_0", []), "rectangle_5", [l_left, l_top, l_right, l_bottom, l_color])
            Nil
        }
            False -> Nil
        }
            jr.call(jr.get_field(this, "preview"), "clear_0", [])
            jr.for_each("", l_units, fn(l_unit) { {
            case jr.truth(jr.call(l_unit, "isDestroyed_0", [])) {
                True -> {
                jr.call(jr.get_field(this, "selected"), "remove_1", [l_unit])
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_any_type = jr.get_field(l_unit, "gdObject")
            let l_center_x = jr.as_i(jr.sub(jr.call(l_any_type, "CenterX_0", []), jr.call(l_unit, "spriteOriginX_0", [])))
            let l_center_y = jr.as_i(jr.sub(jr.call(l_any_type, "CenterY_0", []), jr.call(l_unit, "spriteOriginY_0", [])))
            let l_contains = case jr.truth(l_box) { True -> case jr.truth(case jr.truth(case jr.truth(jr.ge(l_center_x, l_left)) { True -> jr.le(l_center_x, l_right) False -> jr.JBool(False) }) { True -> jr.ge(l_center_y, l_top) False -> jr.JBool(False) }) { True -> jr.le(l_center_y, l_bottom) False -> jr.JBool(False) } False -> jr.call(l_unit, "pathContains_2", [l_x, l_y]) }
            case jr.truth(l_contains) {
                True -> {
                jr.call(jr.get_field(this, "preview"), "add_1", [l_unit])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            case jr.truth(jr.not(l_pressed)) {
            True -> {
            case jr.truth(jr.get_field(this, "subtractive")) {
                True -> {
                jr.call(jr.get_field(this, "selected"), "removeAll_1", [jr.get_field(this, "preview")])
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "selected"), "addAll_1", [jr.get_field(this, "preview")])
                Nil
            }
            }
            jr.call(jr.get_field(this, "preview"), "clear_0", [])
            jr.set_field(this, "dragging", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRtsSelection",
        "org.allbinary.game.canvas.GDRtsSelection",
        "Object",
        [],
        False,
        [#("selected", jr.JNull), #("preview", jr.JNull), #("startX", jr.JInt(0)), #("startY", jr.JInt(0)), #("dragging", jr.JBool(False)), #("additive", jr.JBool(False)), #("subtractive", jr.JBool(False))],
        [],
        [
            jr.Method("reset_0", [], False, c1_m8__reset), 
            jr.Method("contains_2", ["GDGameLayer", "boolean"], False, c1_m9__contains), 
            jr.Method("update_9", ["GDInstructionState", "ArrayList", "GDGameLayer", "int", "int", "String", "String", "String", "int"], False, c1_m10__update), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

