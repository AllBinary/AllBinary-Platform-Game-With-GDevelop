// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDGamepadTester

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "controls", jr.new("ArrayList", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGamepadTester", "NONE", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_m15__connected(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.not(jr.call(jr.call(jr.get_field(this, "state"), "gamepadType_1", [jr.get_field(this, "player")]), "isEmpty_0", []))
}

fn c1_m16__direction(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "state"), "buttonHeld_2", [jr.get_field(this, "player"), jr.JStr("Right")])) {
            True -> {
            jr.ret(jr.JStr("Right"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "state"), "buttonHeld_2", [jr.get_field(this, "player"), jr.JStr("Left")])) {
            True -> {
            jr.ret(jr.JStr("Left"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "state"), "buttonHeld_2", [jr.get_field(this, "player"), jr.JStr("Down")])) {
            True -> {
            jr.ret(jr.JStr("Down"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(jr.get_field(this, "state"), "buttonHeld_2", [jr.get_field(this, "player"), jr.JStr("Up")])) {
            True -> {
            jr.ret(jr.JStr("Up"))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JStr("Default"))
        jr.JNull
    })
}

fn c1_m17__offset(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_right, l_vertical] = jargs
    jr.as_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_f(jr.get_static("GDGamepadTester", "TRAVEL")), jr.call(jr.get_field(this, "state"), "axisValue_3", [jr.get_field(this, "player"), case jr.truth(l_right) { True -> jr.JStr("Right") False -> jr.JStr("Left") }, case jr.truth(l_vertical) { True -> jr.JStr("Vertical") False -> jr.JStr("Horizontal") }]))]))
}

fn c1_m18__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_control, l_left, l_top, l_scale, l_alpha, l_direction] = jargs
    let l_left = jr.as_i(l_left)
    let l_top = jr.as_i(l_top)
    let l_scale = jr.as_d(l_scale)
    let l_alpha = jr.as_i(l_alpha)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.call(jr.JStr("Dpad"), "equals_1", [jr.get_field(l_control, "name")])) { True -> jr.not(jr.call(l_direction, "equals_1", [jr.get_field(l_control, "frame")])) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_down = jr.call(jr.get_field(this, "state"), "buttonHeld_2", [jr.get_field(this, "player"), jr.get_field(l_control, "button")])
            let l_x = jr.cell(jr.as_i(jr.get_field(l_control, "x")))
            let l_y = jr.cell(jr.as_i(jr.get_field(l_control, "y")))
            let l_w = jr.cell(jr.as_i(jr.get_static("GDGamepadTester", "CELL")))
            let l_h = jr.cell(jr.as_i(jr.get_static("GDGamepadTester", "CELL")))
            case jr.truth(jr.call(jr.JStr("Cursor"), "equals_1", [jr.get_field(l_control, "frame")])) {
            True -> {
            let l_right = jr.call(jr.JStr("RightStick"), "equals_1", [jr.get_field(l_control, "name")])
            jr.set(l_w, jr.as_i(jr.get_static("GDGamepadTester", "MARKER")))
            jr.set(l_h, jr.as_i(jr.get_static("GDGamepadTester", "MARKER")))
            jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.add(jr.div(jr.sub(jr.get_static("GDGamepadTester", "CELL"), jr.get(l_w)), jr.JInt(2)), jr.call(this, "offset_2", [l_right, jr.JBool(False)]))) }, fn(jv) { jr.set(l_x, jv) })
            jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.add(jr.div(jr.sub(jr.get_static("GDGamepadTester", "CELL"), jr.get(l_h)), jr.JInt(2)), jr.call(this, "offset_2", [l_right, jr.JBool(True)]))) }, fn(jv) { jr.set(l_y, jv) })
            Nil
        }
            False -> case jr.truth(jr.call(jr.JStr("Bar"), "equals_1", [jr.get_field(l_control, "frame")])) {
            True -> {
            case jr.truth(jr.not(l_down)) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.JInt(14)) }, fn(jv) { jr.set(l_x, jv) })
            jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.JInt(90)) }, fn(jv) { jr.set(l_y, jv) })
            jr.set(l_w, jr.as_i(jr.JInt(72)))
            jr.set(l_h, jr.as_i(jr.JInt(6)))
            Nil
        }
            False -> Nil
        }
        }
            let l_screen_x = jr.as_i(jr.add(l_left, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get(l_x)), l_scale)]))))
            let l_screen_y = jr.as_i(jr.add(l_top, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get(l_y)), l_scale)]))))
            let l_screen_w = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get(l_w)), l_scale)])))
            let l_screen_h = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get(l_h)), l_scale)])))
            case jr.truth(case jr.truth(l_down) { True -> jr.not(jr.call(jr.JStr("Bar"), "equals_1", [jr.get_field(l_control, "frame")])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0xfff7bd53))])
            jr.call(l_graphics, "fillRect_4", [l_screen_x, l_screen_y, l_screen_w, l_screen_h])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(l_alpha, jr.JInt(255))) { True -> jr.eq(l_screen_w, jr.call(jr.call(jr.get_field(l_control, "image"), "getSource_0", []), "getWidth_0", [])) False -> jr.JBool(False) }) { True -> jr.eq(l_screen_h, jr.call(jr.call(jr.get_field(l_control, "image"), "getSource_0", []), "getHeight_0", [])) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "drawImage_4", [jr.call(jr.get_field(l_control, "image"), "getSource_0", []), l_screen_x, l_screen_y, jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
            Nil
        }
            False -> {
            jr.call(jr.get_field(l_control, "image"), "draw_7", [l_graphics, l_screen_x, l_screen_y, jr.JInt(0), l_screen_w, l_screen_h, jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.get_static("GDGamepadTester", "WHITE"))])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m19__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_alpha = jr.as_i(jr.to_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity")))
            case jr.truth(jr.le(l_alpha, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_available_width = jr.as_i(jr.call(l_graphics, "getClipWidth_0", []))
            let l_available_height = jr.as_i(jr.call(l_graphics, "getClipHeight_0", []))
            let l_scale = jr.as_d(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "sceneWidth"), jr.JInt(0))) { True -> jr.gt(jr.get_field(this, "sceneHeight"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_available_width, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(l_available_height, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.call_static("Math", "min_2", [jr.JDouble(1.0), jr.call_static("Math", "min_2", [jr.div(jr.to_d(l_available_width), jr.to_d(jr.get_field(this, "sceneWidth"))), jr.div(jr.to_d(l_available_height), jr.to_d(jr.get_field(this, "sceneHeight")))])]) False -> jr.JInt(1) })
            let l_left = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_x), l_scale)])))
            let l_top = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_y), l_scale)])))
            let l_old_color = jr.as_i(jr.call(l_graphics, "getColor_0", []))
            let l_old_font = jr.call(l_graphics, "getFont_0", [])
            jr.try_catch(fn() {
            let l_online = jr.call(this, "connected_0", [])
            jr.call(l_graphics, "setColor_1", [case jr.truth(l_online) { True -> jr.JInt(jr.wrap_i(0xff404040)) False -> jr.JInt(jr.wrap_i(0xff292929)) }])
            jr.call(l_graphics, "fillRect_4", [l_left, l_top, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "width")), l_scale)])), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "height")), l_scale)]))])
            let l_direction = jr.call(this, "direction_0", [])
            jr.for_each_simple(jr.get_field(this, "controls"), fn(l_control) { {
                jr.call(this, "draw_7", [l_graphics, l_control, l_left, l_top, l_scale, l_alpha, l_direction])
                Nil
            } })
            let l_center = jr.as_i(jr.add(l_left, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.JDouble(65.0), l_scale)]))))
            jr.call(l_graphics, "setColor_1", [case jr.truth(l_online) { True -> jr.JInt(jr.wrap_i(0xffe4e4e4)) False -> jr.JInt(jr.wrap_i(0xff989898)) }])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_BOLD"), jr.call_static("Math", "max_2", [jr.JInt(12), jr.to_i(jr.mul(jr.JDouble(46.0), l_scale))])])])
            jr.call(l_graphics, "drawString_4", [jr.concat(jr.JStr("P"), jr.get_field(this, "player")), l_center, jr.add(l_top, jr.to_i(jr.mul(jr.JDouble(53.0), l_scale))), jr.bor(jr.get_static("Graphics", "HCENTER"), jr.get_static("Graphics", "TOP"))])
            jr.call(l_graphics, "setFont_1", [jr.call_static("MidpFont", "getFont_3", [jr.get_static("MidpFont", "FACE_SYSTEM"), jr.get_static("MidpFont", "STYLE_PLAIN"), jr.call_static("Math", "max_2", [jr.JInt(9), jr.to_i(jr.mul(jr.JDouble(16.0), l_scale))])])])
            jr.call(l_graphics, "drawString_4", [case jr.truth(l_online) { True -> jr.JStr("Connected") False -> jr.JStr("Disconnected") }, l_center, jr.add(l_top, jr.to_i(jr.mul(jr.JDouble(123.0), l_scale))), jr.bor(jr.get_static("Graphics", "HCENTER"), jr.get_static("Graphics", "TOP"))])
            Nil
        }, [], fn() {
            jr.call(l_graphics, "setFont_1", [l_old_font])
            jr.call(l_graphics, "setColor_1", [l_old_color])
            Nil
        })
        jr.JNull
    })
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_player, l_specs, l_width, l_height, l_scene_width, l_scene_height] = jargs
    let l_player = jr.as_i(l_player)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_scene_width = jr.as_i(l_scene_width)
    let l_scene_height = jr.as_i(l_scene_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "state", l_state)
        jr.set_field(this, "player", jr.as_i(l_player))
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "sceneWidth", jr.as_i(l_scene_width))
        jr.set_field(this, "sceneHeight", jr.as_i(l_scene_height))
        jr.for_each_simple(l_specs, fn(l_spec) { {
            case jr.truth(case jr.truth(jr.eq(jr.alen(l_spec), jr.JInt(5))) { True -> jr.not(jr.call(jr.aget(l_spec, jr.JInt(2)), "isEmpty_0", [])) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_field(this, "controls"), "add_1", [jr.new("GDGamepadTester$Control", [l_state, l_spec])])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGamepadTester",
        "org.allbinary.game.canvas.GDGamepadTester",
        "Object",
        [],
        False,
        [#("state", jr.JNull), #("controls", jr.JNull), #("sceneWidth", jr.JInt(0)), #("sceneHeight", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("player", jr.JInt(0))],
        [#("NONE", jr.JNull), #("CELL", jr.as_i(jr.JInt(100))), #("MARKER", jr.as_i(jr.JInt(16))), #("TRAVEL", jr.as_i(jr.JInt(34))), #("WHITE", jr.as_i(jr.JInt(jr.wrap_i(0xffffff))))],
        [
            jr.Method("connected_0", [], False, c1_m15__connected), 
            jr.Method("direction_0", [], False, c1_m16__direction), 
            jr.Method("offset_2", ["boolean", "boolean"], False, c1_m17__offset), 
            jr.Method("draw_7", ["Graphics", "GDGamepadTester$Control", "int", "int", "double", "int", "String"], False, c1_m18__draw), 
            jr.Method("paint_4", ["Graphics", "GDGameLayer", "int", "int"], False, c1_m19__paint), 
            jr.Method("jinit_7", ["GDInstructionState", "int", "StringArrArr", "int", "int", "int", "int"], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDGamepadTester$Control

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_spec] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "name", jr.aget(l_spec, jr.JInt(0)))
            jr.set_field(this, "frame", jr.aget(l_spec, jr.JInt(1)))
            jr.set_field(this, "image", jr.aget(jr.call(l_state, "worldImage_1", [jr.aget(l_spec, jr.JInt(2))]), jr.JInt(0)))
            jr.set_field(this, "x", jr.as_i(jr.to_i(jr.call_static("Double", "parseDouble_1", [jr.aget(l_spec, jr.JInt(3))]))))
            jr.set_field(this, "y", jr.as_i(jr.to_i(jr.call_static("Double", "parseDouble_1", [jr.aget(l_spec, jr.JInt(4))]))))
            case jr.truth(jr.call(jr.get_field(this, "name"), "endsWith_1", [jr.JStr("_Button")])) {
                True -> {
                jr.set_field(this, "button", jr.call(jr.get_field(this, "name"), "substring_2", [jr.JInt(0), jr.sub(jr.call(jr.get_field(this, "name"), "length_0", []), jr.JInt(7))]))
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("LeftTrigger"), "equals_1", [jr.get_field(this, "name")])) {
                True -> {
                jr.set_field(this, "button", jr.JStr("LT"))
                Nil
            }
                False -> case jr.truth(jr.call(jr.JStr("RightTrigger"), "equals_1", [jr.get_field(this, "name")])) {
                True -> {
                jr.set_field(this, "button", jr.JStr("RT"))
                Nil
            }
                False -> {
                jr.set_field(this, "button", jr.get_field(this, "name"))
                Nil
            }
            }
            }
            }
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDGamepadTester$Control",
        "org.allbinary.game.canvas.GDGamepadTester$Control",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("frame", jr.JNull), #("button", jr.JNull), #("x", jr.JInt(0)), #("y", jr.JInt(0)), #("image", jr.JNull)],
        [],
        [
            jr.Method("jinit_2", ["GDInstructionState", "StringArr"], False, c2_jinit7)],
        c2_jfields,
        c2_jclinit,
    )
}

