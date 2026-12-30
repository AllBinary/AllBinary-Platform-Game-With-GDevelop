// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDChatBubble

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "message", jr.JStr(""))
    jr.set_field(this, "title", jr.JStr(""))
    jr.set_field(this, "lines", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "style", jr.new("GDRichText", []))
    jr.set_field(this, "nameStyle", jr.new("GDRichText", []))
    jr.set_field(this, "nameLayers", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "heading", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDChatBubble", "NONE", jr.new("GDChatBubble", [jr.JStr("255;255;255"), jr.JStr("")]))
    jr.JNull
}

fn c1_m12__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_message, l_title] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.set_field(this, "x", jr.as_i(l_x))
        jr.set_field(this, "y", jr.as_i(l_y))
        jr.set_field(this, "title", l_title)
        case jr.truth(jr.not(jr.call(jr.get_field(this, "message"), "equals_1", [l_message]))) {
            True -> {
            jr.set_field(this, "message", l_message)
            jr.set_field(this, "lines", jr.call(l_message, "split_2", [jr.JStr("\n"), jr.JInt(-1)]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__namelayer(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer] = jargs
        case jr.truth(case jr.truth(jr.eq(jr.alen(jr.get_field(this, "nameLayers")), jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ne(jr.aget(jr.get_field(this, "nameLayers"), jr.JInt(0)), l_layer) }) {
            True -> {
            jr.set_field(this, "nameLayers", jr.array_of("L", [l_layer]))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m19__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_layer] = jargs
        jr.set_field(jr.get_field(this, "style"), "size", jr.as_i(case jr.truth(jr.gt(jr.alen(jr.get_field(this, "lines")), jr.JInt(4))) { True -> jr.JInt(16) False -> jr.JInt(20) }))
        jr.set_field(jr.get_field(this, "style"), "color", jr.JInt(0))
        let l_w = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(100), jr.add(jr.get_field(jr.get_field(l_layer, "gdObject"), "width"), jr.JInt(48))]))
        let l_h = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(60), jr.add(jr.get_field(jr.get_field(l_layer, "gdObject"), "height"), jr.JInt(36))]))
        let l_px = jr.as_i(jr.sub(jr.get_field(this, "x"), jr.JInt(32)))
        let l_py = jr.as_i(jr.sub(jr.sub(jr.get_field(this, "y"), jr.JInt(24)), l_h))
        case jr.truth(case jr.truth(jr.ne(l_w, jr.get_field(this, "width"))) { True -> jr.JBool(True) False -> jr.ne(l_h, jr.get_field(this, "height")) }) {
            True -> {
            jr.set_field(this, "width", jr.as_i(l_w))
            jr.set_field(this, "height", jr.as_i(l_h))
            jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_w, jr.add(l_h, jr.JInt(24)))]))
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.add(l_h, jr.JInt(24))) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                let l_radius = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.JInt(10), jr.call_static("Math", "min_2", [jr.get(l_row), jr.sub(jr.sub(l_h, jr.JInt(1)), jr.get(l_row))]))]))
                let l_inset = jr.as_i(case jr.truth(jr.lt(jr.get(l_row), l_h)) { True -> jr.sub(jr.JInt(10), jr.to_i(jr.call_static("Math", "sqrt_1", [jr.sub(jr.JInt(100), jr.mul(l_radius, l_radius))]))) False -> jr.JInt(0) })
                let l_start = jr.as_i(case jr.truth(jr.lt(jr.get(l_row), l_h)) { True -> l_inset False -> jr.JInt(32) })
                let l_end = jr.as_i(case jr.truth(jr.lt(jr.get(l_row), l_h)) { True -> jr.sub(l_w, l_inset) False -> jr.sub(jr.add(jr.add(jr.JInt(32), l_h), jr.JInt(24)), jr.get(l_row)) })
                {
                    let l_col = jr.cell(jr.as_i(l_start))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), l_end) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get(l_row), l_w), jr.get(l_col)), jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "background"))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
        jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), l_w, l_px, l_py, l_w, jr.add(l_h, jr.JInt(24)), jr.JBool(True)])
        case jr.truth(jr.not(jr.call(jr.get_field(this, "title"), "isEmpty_0", []))) {
            True -> {
            let l_label_width = jr.as_i(jr.add(jr.JInt(15), jr.mul(jr.call(jr.get_field(this, "title"), "length_0", []), jr.JInt(10))))
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "heading")), jr.mul(l_label_width, jr.JInt(24)))) {
                True -> {
                jr.set_field(this, "heading", jr.new_array("I", 1, [jr.mul(l_label_width, jr.JInt(24))]))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "heading"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(this, "heading"), jr.get(l_i), jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), jr.get_field(this, "tag"))))
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "heading"), jr.JInt(0), l_label_width, jr.sub(l_px, jr.JInt(3)), jr.sub(l_py, jr.JInt(15)), l_label_width, jr.JInt(24), jr.JBool(True)])
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "nameLayers")), jr.JInt(0))) {
                True -> {
                jr.set_field(jr.get_field(this, "nameStyle"), "size", jr.as_i(jr.JInt(15)))
                jr.set_field(jr.get_field(this, "nameStyle"), "color", jr.JInt(jr.wrap_i(0xffffff)))
                jr.call(jr.get_field(this, "nameStyle"), "paint_4", [l_graphics, jr.aget(jr.get_field(this, "nameLayers"), jr.JInt(0)), jr.add(l_px, jr.JInt(4)), jr.sub(l_py, jr.JInt(12))])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.not(jr.call(jr.get_field(this, "style"), "paint_4", [l_graphics, l_layer, jr.add(l_px, jr.JInt(24)), jr.add(l_py, jr.JInt(18))]))) {
            True -> {
            jr.call(this, "fallback_1", [l_graphics])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m20__fallback(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        let l_font = jr.call(l_graphics, "getFont_0", [])
        let l_row = jr.as_i(jr.call(l_font, "getHeight_0", []))
        let l_longest = jr.cell(jr.as_i(jr.call(l_font, "stringWidth_1", [jr.get_field(this, "title")])))
        jr.for_each_simple(jr.get_field(this, "lines"), fn(l_line) { {
            jr.set(l_longest, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_longest), jr.call(l_font, "stringWidth_1", [l_line])])))
            Nil
        } })
        let l_left = jr.as_i(jr.sub(jr.get_field(this, "x"), jr.JInt(32)))
        let l_top = jr.as_i(jr.sub(jr.sub(jr.get_field(this, "y"), jr.JInt(24)), jr.get_field(this, "height")))
        let l_previous = jr.as_i(jr.call(l_graphics, "getColor_0", []))
        jr.call(l_graphics, "setColor_1", [jr.get_field(this, "background")])
        jr.call(l_graphics, "fillRoundRect_6", [l_left, l_top, jr.add(jr.get(l_longest), jr.JInt(48)), jr.add(jr.mul(l_row, jr.alen(jr.get_field(this, "lines"))), jr.JInt(36)), jr.JInt(20), jr.JInt(20)])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(25)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_graphics, "drawLine_4", [jr.get_field(this, "x"), jr.sub(jr.get_field(this, "y"), jr.get(l_index)), jr.add(jr.get_field(this, "x"), jr.get(l_index)), jr.sub(jr.get_field(this, "y"), jr.get(l_index))])
            Nil
        })
            Nil
        }
        jr.call(l_graphics, "setColor_1", [jr.JInt(0)])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.alen(jr.get_field(this, "lines"))) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_graphics, "drawString_4", [jr.aget(jr.get_field(this, "lines"), jr.get(l_index)), jr.add(l_left, jr.JInt(24)), jr.add(jr.add(l_top, jr.JInt(18)), jr.mul(jr.get(l_index), l_row)), jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
            Nil
        })
            Nil
        }
        case jr.truth(jr.not(jr.call(jr.get_field(this, "title"), "isEmpty_0", []))) {
            True -> {
            jr.call(l_graphics, "setColor_1", [jr.get_field(this, "tag")])
            jr.call(l_graphics, "fillRoundRect_6", [jr.sub(l_left, jr.JInt(3)), jr.sub(l_top, jr.div(l_row, jr.JInt(2))), jr.add(jr.call(l_font, "stringWidth_1", [jr.get_field(this, "title")]), jr.JInt(16)), jr.add(l_row, jr.JInt(6)), jr.JInt(10), jr.JInt(10)])
            jr.call(l_graphics, "setColor_1", [jr.JInt(jr.wrap_i(0xffffff))])
            jr.call(l_graphics, "drawString_4", [jr.get_field(this, "title"), jr.add(l_left, jr.JInt(4)), jr.add(jr.sub(l_top, jr.div(l_row, jr.JInt(2))), jr.JInt(3)), jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
            Nil
        }
            False -> Nil
        }
        jr.call(l_graphics, "setColor_1", [l_previous])
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_background, l_tag] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "background", jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_background])))
        jr.set_field(this, "tag", jr.as_i(case jr.truth(jr.call(l_tag, "isEmpty_0", [])) { True -> jr.get_field(this, "background") False -> jr.call_static("GDRichText", "rgb_1", [l_tag]) }))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDChatBubble",
        "org.allbinary.game.layer.GDChatBubble",
        "Object",
        [],
        False,
        [#("background", jr.JInt(0)), #("tag", jr.JInt(0)), #("message", jr.JNull), #("title", jr.JNull), #("lines", jr.JNull), #("x", jr.JInt(0)), #("y", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("style", jr.JNull), #("nameStyle", jr.JNull), #("nameLayers", jr.JNull), #("pixels", jr.JNull), #("heading", jr.JNull)],
        [#("NONE", jr.JNull)],
        [
            jr.Method("update_4", ["int", "int", "String", "String"], False, c1_m12__update), 
            jr.Method("nameLayer_1", ["GDGameLayer"], False, c1_m16__namelayer), 
            jr.Method("paint_2", ["Graphics", "GDGameLayer"], False, c1_m19__paint), 
            jr.Method("fallback_1", ["Graphics"], False, c1_m20__fallback), 
            jr.Method("jinit_2", ["String", "String"], False, c1_jinit11)],
        c1_jfields,
        c1_jclinit,
    )
}

