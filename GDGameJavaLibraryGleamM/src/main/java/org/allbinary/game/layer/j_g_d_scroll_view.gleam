// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDScrollView

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "view", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "pointer", jr.as_i(jr.JInt(-1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDScrollView", "EMPTY", jr.new("GDScrollView", []))
    jr.JNull
}

fn c1_m18__position(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "offset"))
}

fn c1_m19__range(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "limit"))
}

fn c1_m20__thumby(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position] = jargs
    let l_position = jr.as_i(l_position)
    jr.as_i(case jr.truth(jr.eq(jr.get_field(this, "limit"), jr.JInt(0))) { True -> jr.JInt(0) False -> jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_f(l_position), jr.to_f(jr.sub(jr.get_field(this, "height"), jr.get_field(this, "thumb")))), jr.to_f(jr.get_field(this, "limit")))]) })
}

fn c1_m21__drag(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_x, l_y, l_current_y, l_released] = jargs
    let l_id = jr.as_i(l_id)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_current_y = jr.as_i(l_current_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "limit"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_x, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.get_field(this, "width")) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.get_field(this, "height")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.get_field(this, "pointer"), jr.JInt(-1))) {
            True -> {
            jr.set_field(this, "pointer", jr.as_i(l_id))
            jr.set_field(this, "initial", jr.as_i(jr.get_field(this, "offset")))
            jr.set_field(this, "start", jr.as_i(l_y))
            jr.set_field(this, "thumbDrag", case jr.truth(jr.gt(jr.get_field(this, "track"), jr.JInt(0))) { True -> jr.ge(l_x, jr.sub(jr.get_field(this, "width"), jr.get_field(this, "track"))) False -> jr.JBool(False) })
            let l_top = jr.as_i(jr.call(this, "thumbY_1", [jr.get_field(this, "offset")]))
            jr.set_field(this, "page", case jr.truth(jr.get_field(this, "thumbDrag")) { True -> case jr.truth(jr.lt(l_y, l_top)) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.add(l_top, jr.get_field(this, "thumb"))) } False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "pointer"), l_id)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "page")) {
            True -> {
            case jr.truth(l_released) {
                True -> {
                jr.set_field(this, "offset", jr.as_i(case jr.truth(jr.lt(l_current_y, jr.call(this, "thumbY_1", [jr.get_field(this, "initial")]))) { True -> jr.JInt(0) False -> jr.get_field(this, "limit") }))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            let l_delta = jr.as_i(jr.sub(l_current_y, jr.get_field(this, "start")))
            let l_change = jr.as_i(case jr.truth(jr.get_field(this, "thumbDrag")) { True -> jr.call_static("Math", "round_1", [jr.div(jr.mul(jr.to_f(l_delta), jr.to_f(jr.get_field(this, "limit"))), jr.call_static("Math", "max_2", [jr.JInt(1), jr.sub(jr.get_field(this, "height"), jr.get_field(this, "thumb"))]))]) False -> jr.neg(l_delta) })
            jr.set_field(this, "offset", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.get_field(this, "limit"), jr.add(jr.get_field(this, "initial"), l_change)])])))
            Nil
        }
        }
            case jr.truth(l_released) {
            True -> {
            jr.set_field(this, "pointer", jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m22__end(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "pointer", jr.as_i(jr.JInt(-1)))
    jr.JNull
}

fn c1_m23__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_position = jr.as_i(jr.get_field(this, "offset"))
        let l_top = jr.as_i(jr.call(this, "thumbY_1", [l_position]))
        let l_text_width = jr.as_i(jr.sub(jr.get_field(this, "width"), jr.get_field(this, "track")))
        {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_row), jr.get_field(this, "height")) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            let l_dest = jr.as_i(jr.mul(jr.get(l_row), jr.get_field(this, "width")))
            jr.call_static("System", "arraycopy_5", [jr.get_field(this, "pixels"), jr.mul(jr.add(l_position, jr.get(l_row)), jr.get_field(this, "stride")), jr.get_field(this, "view"), l_dest, l_text_width])
            case jr.truth(jr.eq(jr.get_field(this, "track"), jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            jr.call_static("System", "arraycopy_5", [jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "stride")), l_text_width), jr.get_field(this, "view"), jr.add(l_dest, l_text_width), jr.get_field(this, "track")])
            case jr.truth(case jr.truth(jr.ge(jr.get(l_row), l_top)) { True -> jr.lt(jr.get(l_row), jr.add(l_top, jr.get_field(this, "thumb"))) False -> jr.JBool(False) }) {
                True -> {
                let l_start = jr.as_i(jr.add(jr.mul(jr.sub(jr.get(l_row), l_top), jr.get_field(this, "stride")), jr.get_field(this, "width")))
                {
                    let l_col = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), jr.get_field(this, "track")) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_color = jr.as_i(jr.aget(jr.get_field(this, "pixels"), jr.add(l_start, jr.get(l_col))))
                    case jr.truth(jr.gt(jr.ushr(l_color, jr.JInt(24)), jr.JInt(127))) {
                        True -> {
                        jr.aset(jr.get_field(this, "view"), jr.add(jr.add(l_dest, l_text_width), jr.get(l_col)), jr.as_i(l_color))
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
            Nil
        })
            Nil
        }
        jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "view"), jr.JInt(0), jr.get_field(this, "width"), l_x, l_y, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])
    jr.JNull
}

fn c1_jinit16(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit17(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_asset, l_width, l_height, l_track, l_thumb] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_track = jr.as_i(l_track)
    let l_thumb = jr.as_i(l_thumb)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_atlas = jr.call_static("GDWorldImage", "load_1", [l_asset])
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "track", jr.as_i(l_track))
        jr.set_field(this, "thumb", jr.as_i(l_thumb))
        jr.set_field(this, "stride", jr.as_i(jr.call(l_atlas, "getWidth_0", [])))
        jr.set_field(this, "limit", jr.as_i(jr.sub(jr.call(l_atlas, "getHeight_0", []), l_height)))
        case jr.truth(case jr.truth(case jr.truth(jr.lt(jr.get_field(this, "limit"), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(jr.get_field(this, "stride"), jr.add(l_width, l_track)) }) { True -> jr.JBool(True) False -> jr.gt(l_thumb, l_height) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [l_asset]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "stride"), jr.call(l_atlas, "getHeight_0", []))]))
        jr.set_field(this, "view", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
        jr.call(l_atlas, "getRGB_7", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "stride"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "stride"), jr.call(l_atlas, "getHeight_0", [])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDScrollView",
        "org.allbinary.game.layer.GDScrollView",
        "Object",
        [],
        False,
        [#("width", jr.JInt(0)), #("height", jr.JInt(0)), #("track", jr.JInt(0)), #("thumb", jr.JInt(0)), #("stride", jr.JInt(0)), #("limit", jr.JInt(0)), #("pixels", jr.JNull), #("view", jr.JNull), #("pointer", jr.JInt(0)), #("start", jr.JInt(0)), #("initial", jr.JInt(0)), #("thumbDrag", jr.JBool(False)), #("page", jr.JBool(False)), #("offset", jr.JInt(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("position_0", [], False, c1_m18__position), 
            jr.Method("range_0", [], False, c1_m19__range), 
            jr.Method("thumbY_1", ["int"], False, c1_m20__thumby), 
            jr.Method("drag_5", ["int", "int", "int", "int", "boolean"], False, c1_m21__drag), 
            jr.Method("end_0", [], False, c1_m22__end), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m23__paint), 
            jr.Method("jinit_0", [], False, c1_jinit16), 
            jr.Method("jinit_5", ["String", "int", "int", "int", "int"], False, c1_jinit17)],
        c1_jfields,
        c1_jclinit,
    )
}

