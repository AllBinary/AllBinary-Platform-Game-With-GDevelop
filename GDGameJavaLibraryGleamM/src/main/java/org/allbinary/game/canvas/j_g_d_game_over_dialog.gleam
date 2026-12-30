// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameOverDialog

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "scoreLabel", jr.JStr(""))
    jr.set_field(this, "challenge", jr.JStr(""))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGameOverDialog", "EMPTY", jr.new("GDGameOverDialog", [jr.JStr(""), jr.JStr(""), jr.JStr(""), jr.JInt(0), jr.new_array("I", 1, [jr.JInt(0)])]))
    jr.JNull
}

fn c1_m11__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "ready", jr.JBool(False))
    jr.JNull
}

fn c1_m12__setscore(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_score] = jargs
    let l_score = jr.as_i(l_score)
        jr.set_field(this, "scoreLabel", jr.concat(jr.concat(jr.JStr("You got "), l_score), jr.JStr(" points!")))
        jr.set_field(this, "challenge", case jr.truth(jr.lt(l_score, jr.get_field(this, "maximum"))) { True -> jr.concat(jr.concat(jr.JStr("Can you get "), jr.get_field(this, "maximum")), jr.JStr(" points?")) False -> jr.get_field(this, "highScore") })
        jr.set_field(this, "ready", jr.JBool(True))
    jr.JNull
}

fn c1_m13__retryclicked(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_layer] = jargs
    case jr.truth(case jr.truth(jr.get_field(this, "ready")) { True -> jr.call(l_layer, "isVisible_0", []) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_state, "titleHit_2", [l_layer, jr.get_field(this, "bounds")]), jr.JInt(0)) False -> jr.JBool(False) }
}

fn c1_m14__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_width, l_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "ready"))) { True -> jr.JBool(True) False -> jr.le(l_width, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)), jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.le(jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)), jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_font = jr.call(l_graphics, "getFont_0", [])
            let l_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            jr.try_catch(fn() {
            let l_center = jr.as_i(jr.add(l_x, jr.div(l_width, jr.JInt(2))))
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_x, l_y, l_width, l_height, jr.JInt(jr.wrap_i(0x20213b))])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.call_static("Math", "max_2", [jr.JInt(12), jr.div(l_height, jr.JInt(11))])])])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "header"), l_center, jr.add(l_y, jr.div(l_height, jr.JInt(4)))])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.call_static("Math", "max_2", [jr.JInt(10), jr.div(l_height, jr.JInt(16))])])])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "scoreLabel"), l_center, jr.add(l_y, jr.div(jr.mul(l_height, jr.JInt(2)), jr.JInt(5)))])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "challenge"), l_center, jr.add(l_y, jr.div(jr.mul(l_height, jr.JInt(3)), jr.JInt(5)))])
            let l_left = jr.as_i(jr.add(l_x, jr.div(jr.mul(jr.aget(jr.get_field(this, "bounds"), jr.JInt(2)), l_width), jr.aget(jr.get_field(this, "bounds"), jr.JInt(0)))))
            let l_top = jr.as_i(jr.add(l_y, jr.div(jr.mul(jr.aget(jr.get_field(this, "bounds"), jr.JInt(3)), l_height), jr.aget(jr.get_field(this, "bounds"), jr.JInt(1)))))
            let l_w = jr.as_i(jr.div(jr.mul(jr.aget(jr.get_field(this, "bounds"), jr.JInt(4)), l_width), jr.aget(jr.get_field(this, "bounds"), jr.JInt(0))))
            let l_h = jr.as_i(jr.div(jr.mul(jr.aget(jr.get_field(this, "bounds"), jr.JInt(5)), l_height), jr.aget(jr.get_field(this, "bounds"), jr.JInt(1))))
            jr.call_static("GDSettingsDialog", "box_6", [l_graphics, l_left, l_top, l_w, l_h, jr.JInt(jr.wrap_i(0x783ac2))])
            jr.call_static("GDSettingsDialog", "center_4", [l_graphics, jr.get_field(this, "retry"), jr.add(l_left, jr.div(l_w, jr.JInt(2))), jr.add(l_top, jr.div(l_h, jr.JInt(2)))])
            Nil
        }, [], fn() {
            jr.call(l_graphics, "setFont_1", [l_font])
            jr.call(l_graphics, "setColor_1", [l_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_header, l_high_score, l_retry, l_maximum, l_bounds] = jargs
    let l_maximum = jr.as_i(l_maximum)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "header", l_header)
        jr.set_field(this, "highScore", l_high_score)
        jr.set_field(this, "retry", l_retry)
        jr.set_field(this, "maximum", jr.as_i(l_maximum))
        jr.set_field(this, "bounds", l_bounds)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameOverDialog",
        "org.allbinary.game.canvas.GDGameOverDialog",
        "Object",
        [],
        False,
        [#("header", jr.JNull), #("highScore", jr.JNull), #("retry", jr.JNull), #("maximum", jr.JInt(0)), #("bounds", jr.JNull), #("ready", jr.JBool(False)), #("scoreLabel", jr.JNull), #("challenge", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("reset_0", [], False, c1_m11__reset), 
            jr.Method("setScore_1", ["int"], False, c1_m12__setscore), 
            jr.Method("retryClicked_2", ["GDInstructionState", "GDGameLayer"], False, c1_m13__retryclicked), 
            jr.Method("paint_5", ["Graphics", "int", "int", "int", "int"], False, c1_m14__paint), 
            jr.Method("jinit_5", ["String", "String", "String", "int", "intArr"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

