// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDRichText

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "family", jr.JStr("Arial"))
    jr.set_field(this, "align", jr.JStr("left"))
    jr.set_field(this, "size", jr.as_i(jr.JInt(24)))
    jr.set_field(this, "fontScale", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "fontPixels", jr.as_d(jr.JDouble(24.0)))
    jr.set_field(this, "color", jr.as_i(jr.JInt(jr.wrap_i(0xffffff))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDRichText", "NONE", jr.new("GDRichText", []))
    jr.set_static("GDRichText", "renderer", jr.new("GDRichText$Renderer", []))
    jr.JNull
}

fn c1_m4__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_renderer] = jargs
        jr.set_static("GDRichText", "renderer", l_renderer)
    jr.JNull
}

fn c1_m12__refreshdimensions(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "size", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "fontPixels"), jr.get_field(this, "fontScale"))]))])))
        jr.set_field(this, "wrap", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.get_field(this, "naturalWrap"), jr.get_field(this, "fontScale"))]))])))
    jr.JNull
}

fn c1_m23__configure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_font, l_alignment, l_font_size, l_color, l_width] = jargs
    let l_font_size = jr.as_i(l_font_size)
    let l_color = jr.as_i(l_color)
    let l_width = jr.as_i(l_width)
        jr.set_field(this, "markup", jr.JBool(True))
        jr.set_field(this, "family", l_font)
        jr.set_field(this, "align", l_alignment)
        jr.set_field(this, "size", jr.as_i(l_font_size))
        jr.set_field(this, "fontPixels", jr.as_d(jr.to_d(l_font_size)))
        jr.set_field(this, "naturalWrap", jr.as_d(jr.to_d(l_width)))
        jr.set_field(this, "color", jr.as_i(l_color))
        jr.set_field(this, "wrap", jr.as_i(l_width))
    jr.JNull
}

fn c1_m24__configureoutlined(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_alignment, l_font_size, l_color, l_width, l_stroke_color, l_stroke_width] = jargs
    let l_font_size = jr.as_i(l_font_size)
    let l_color = jr.as_i(l_color)
    let l_width = jr.as_i(l_width)
    let l_stroke_width = jr.as_i(l_stroke_width)
        jr.call(this, "configure_5", [jr.get_field(this, "family"), l_alignment, l_font_size, l_color, l_width])
        jr.set_field(this, "markup", jr.JBool(False))
        jr.set_field(this, "outline", jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_stroke_color])))
        jr.set_field(this, "outlineWidth", jr.as_i(l_stroke_width))
    jr.JNull
}

fn c1_m25__rgb(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_value, "startsWith_1", [jr.JStr("#")])) {
            True -> {
            jr.ret(jr.as_i(jr.call_static("Integer", "parseInt_2", [jr.call(l_value, "substring_1", [jr.JInt(1)]), jr.JInt(16)])))
            Nil
        }
            False -> Nil
        }
            let l_first = jr.as_i(jr.call(l_value, "indexOf_1", [jr.JChar(59)]))
            let l_last = jr.as_i(jr.call(l_value, "lastIndexOf_1", [jr.JChar(59)]))
            case jr.truth(case jr.truth(jr.le(l_first, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.eq(l_first, l_last) }) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [l_value]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.bor(jr.bor(jr.shl(jr.call_static("Integer", "parseInt_1", [jr.call(l_value, "substring_2", [jr.JInt(0), l_first])]), jr.JInt(16)), jr.shl(jr.call_static("Integer", "parseInt_1", [jr.call(l_value, "substring_2", [jr.add(l_first, jr.JInt(1)), l_last])]), jr.JInt(8))), jr.call_static("Integer", "parseInt_1", [jr.call(l_value, "substring_1", [jr.add(l_last, jr.JInt(1))])]))))
        jr.JNull
    })
}

fn c1_m26__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.call(jr.get_static("GDRichText", "renderer"), "paint_5", [this, l_graphics, l_layer, l_x, l_y])
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRichText",
        "org.allbinary.game.layer.GDRichText",
        "Object",
        [],
        False,
        [#("markup", jr.JBool(False)), #("family", jr.JNull), #("align", jr.JNull), #("size", jr.JInt(0)), #("fontScale", jr.JDouble(0.0)), #("fontPixels", jr.JDouble(0.0)), #("naturalWrap", jr.JDouble(0.0)), #("wrap", jr.JInt(0)), #("color", jr.JInt(0)), #("outline", jr.JInt(0)), #("outlineWidth", jr.JInt(0)), #("shadow", jr.JBool(False)), #("shadowColor", jr.JInt(0)), #("distance", jr.JInt(0)), #("direction", jr.JDouble(0.0)), #("drawnLines", jr.JInt(0)), #("drawnStyles", jr.JInt(0))],
        [#("NONE", jr.JNull), #("renderer", jr.JNull)],
        [
            jr.Method("install_1", ["GDRichText$Renderer"], True, c1_m4__install), 
            jr.Method("refreshDimensions_0", [], False, c1_m12__refreshdimensions), 
            jr.Method("configure_5", ["String", "String", "int", "int", "int"], False, c1_m23__configure), 
            jr.Method("configureOutlined_6", ["String", "int", "int", "int", "String", "int"], False, c1_m24__configureoutlined), 
            jr.Method("rgb_1", ["String"], True, c1_m25__rgb), 
            jr.Method("paint_4", ["Graphics", "GDGameLayer", "int", "int"], False, c1_m26__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDRichText$Renderer

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_style, l_graphics, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.JBool(False)
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDRichText$Renderer",
        "org.allbinary.game.layer.GDRichText$Renderer",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("paint_5", ["GDRichText", "Graphics", "GDGameLayer", "int", "int"], False, c2_m1__paint), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

