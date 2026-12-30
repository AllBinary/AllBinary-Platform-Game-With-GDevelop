// Generated Code Do Not Modify
// package org.allbinary.game.init
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class()]
}

// class GDSwtRichText

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cache", jr.new("WeakHashMap", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDSwtRichText", "CONTEXT", jr.new("FontRenderContext", [jr.new("AffineTransform", []), jr.JBool(True), jr.JBool(True)]))
    jr.JNull
}

fn c1_m5__parse(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_base, l_spans] = jargs
        let l_stack = jr.new("ArrayList", [])
        let l_plain = jr.new("StringBuilder", [])
        let l_current = jr.cell(jr.new("GDSwtRichText$Span", [l_base]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_source, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_ch = jr.as_c(jr.call(l_source, "charAt_1", [jr.get(l_i)]))
            case jr.truth(case jr.truth(jr.get_field(l_base, "markup")) { True -> jr.eq(l_ch, jr.JChar(91)) False -> jr.JBool(False) }) {
                True -> {
                let l_end = jr.as_i(jr.call(l_source, "indexOf_2", [jr.JChar(93), jr.add(jr.get(l_i), jr.JInt(1))]))
                case jr.truth(jr.gt(l_end, jr.get(l_i))) {
                    True -> {
                    let l_tag = jr.call(l_source, "substring_2", [jr.add(jr.get(l_i), jr.JInt(1)), l_end])
                    let l_close = case jr.truth(jr.call(l_tag, "startsWith_1", [jr.JStr("/")])) { True -> jr.not(jr.call(l_stack, "isEmpty_0", [])) False -> jr.JBool(False) }
                    let l_next = case jr.truth(l_close) { True -> jr.new("GDSwtRichText$Span", [jr.call(l_stack, "get_1", [jr.sub(jr.call(l_stack, "size_0", []), jr.JInt(1))])]) False -> jr.new("GDSwtRichText$Span", [jr.get(l_current)]) }
                    case jr.truth(case jr.truth(l_close) { True -> jr.JBool(True) False -> jr.call(l_next, "apply_1", [l_tag]) }) {
                        True -> {
                        jr.set_field(jr.get(l_current), "end", jr.call(l_plain, "length_0", []))
                        case jr.truth(jr.gt(jr.get_field(jr.get(l_current), "end"), jr.get_field(jr.get(l_current), "begin"))) {
                            True -> {
                            jr.call(l_spans, "add_1", [jr.get(l_current)])
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(l_close) {
                            True -> {
                            jr.call(l_stack, "remove_1", [jr.sub(jr.call(l_stack, "size_0", []), jr.JInt(1))])
                            Nil
                        }
                            False -> {
                            jr.call(l_stack, "add_1", [jr.get(l_current)])
                            Nil
                        }
                        }
                        jr.set(l_current, l_next)
                        jr.set_field(jr.get(l_current), "begin", jr.call(l_plain, "length_0", []))
                        jr.set(l_i, jr.as_i(l_end))
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(l_ch, jr.JChar(13))) {
                True -> {
                jr.call(l_plain, "append_1", [l_ch])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.set_field(jr.get(l_current), "end", jr.call(l_plain, "length_0", []))
        case jr.truth(jr.gt(jr.get_field(jr.get(l_current), "end"), jr.get_field(jr.get(l_current), "begin"))) {
            True -> {
            jr.call(l_spans, "add_1", [jr.get(l_current)])
            Nil
        }
            False -> Nil
        }
    jr.call(l_plain, "toString_0", [])
}

fn c1_m7__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_style, l_graphics, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_content = jr.call(l_layer, "Text_0", [])
        let l_signature = jr.as_i(jr.call_static("Objects", "hash_11", [jr.get_field(l_style, "family"), jr.get_field(l_style, "align"), jr.get_field(l_style, "size"), jr.get_field(l_style, "color"), jr.get_field(l_style, "wrap"), jr.get_field(l_style, "shadow"), jr.get_field(l_style, "shadowColor"), jr.get_field(l_style, "outline"), jr.get_field(l_style, "outlineWidth"), jr.get_field(l_style, "distance"), jr.get_field(l_style, "direction")]))
        let l_frame = jr.cell(jr.call(jr.get_field(this, "cache"), "get_1", [l_style]))
        case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.get(l_frame), jr.JNull)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(jr.get(l_frame), "signature"), l_signature) }) { True -> jr.JBool(True) False -> jr.not(jr.call(jr.get_field(jr.get(l_frame), "source"), "equals_1", [l_content])) }) {
            True -> {
            jr.set(l_frame, jr.new("GDSwtRichText$Frame", [l_style, l_content, l_signature]))
            jr.call(jr.get_field(this, "cache"), "put_2", [l_style, jr.get(l_frame)])
            jr.call(l_layer, "setTextGeometry_2", [jr.get_field(jr.get(l_frame), "width"), jr.get_field(jr.get(l_frame), "height")])
            Nil
        }
            False -> Nil
        }
        let l_alpha = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(255), jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.get_field(jr.get_field(l_layer, "gdObject"), "opacity"))])]))
        case jr.truth(jr.gt(l_alpha, jr.JInt(0))) {
            True -> {
            let l_pixels = jr.cell(jr.JNull)
            case jr.truth(jr.eq(l_alpha, jr.JInt(255))) {
                True -> {
                jr.set(l_pixels, jr.get_field(jr.get(l_frame), "pixels"))
                Nil
            }
                False -> {
                jr.set(l_pixels, jr.new_array("I", 1, [jr.alen(jr.get_field(jr.get(l_frame), "pixels"))]))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get(l_pixels))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    let l_rgba = jr.as_i(jr.aget(jr.get_field(jr.get(l_frame), "pixels"), jr.get(l_i)))
                    jr.aset(jr.get(l_pixels), jr.get(l_i), jr.as_i(jr.bor(jr.shl(jr.div(jr.mul(jr.ushr(l_rgba, jr.JInt(24)), l_alpha), jr.JInt(255)), jr.JInt(24)), jr.band(l_rgba, jr.JInt(jr.wrap_i(0xffffff))))))
                    Nil
                })
                    Nil
                }
                Nil
            }
            }
            jr.call(l_graphics, "drawRGB_8", [jr.get(l_pixels), jr.JInt(0), jr.get_field(jr.get(l_frame), "width"), l_x, l_y, jr.get_field(jr.get(l_frame), "width"), jr.get_field(jr.get(l_frame), "height"), jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
    jr.JBool(True)
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDRichText$Renderer", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSwtRichText",
        "org.allbinary.game.init.GDSwtRichText",
        "GDRichText$Renderer",
        [],
        False,
        [#("cache", jr.JNull)],
        [#("CONTEXT", jr.JNull)],
        [
            jr.Method("parse_3", ["String", "GDRichText", "ArrayList"], True, c1_m5__parse), 
            jr.Method("paint_5", ["GDRichText", "Graphics", "GDGameLayer", "int", "int"], False, c1_m7__paint), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSwtRichText$Span

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m12__color(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
                {
            jr.switch(jr.call(l_value, "toLowerCase_1", [jr.get_static("Locale", "ROOT")]), [
            #(False, [jr.JStr("red")], fn() {
                    jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0xff0000))))
                Nil
            }),
            #(False, [jr.JStr("blue")], fn() {
                    jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0x0000ff))))
                Nil
            }),
            #(False, [jr.JStr("green")], fn() {
                    jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0x008000))))
                Nil
            }),
            #(False, [jr.JStr("yellow")], fn() {
                    jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0xffff00))))
                Nil
            }),
            #(False, [jr.JStr("white")], fn() {
                    jr.ret(jr.as_i(jr.JInt(jr.wrap_i(0xffffff))))
                Nil
            }),
            #(False, [jr.JStr("black")], fn() {
                    jr.ret(jr.as_i(jr.JInt(0)))
                Nil
            }),
            #(True, [], fn() {
                    jr.ret(jr.as_i(jr.call_static("GDRichText", "rgb_1", [l_value])))
                Nil
            })])
            Nil
            }
        jr.JNull
    })
}

fn c2_m13__apply(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tag] = jargs
    jr.method(fn() {
                let l_equal = jr.as_i(jr.call(l_tag, "indexOf_1", [jr.JChar(61)]))
                let l_token = case jr.truth(jr.lt(l_equal, jr.JInt(0))) { True -> l_tag False -> jr.call(l_tag, "substring_2", [jr.JInt(0), l_equal]) }
                let l_value = jr.call(l_tag, "substring_1", [jr.add(l_equal, jr.JInt(1))])
                jr.try_catch(fn() {
                {
                jr.switch(l_token, [
                #(False, [jr.JStr("b")], fn() {
                        jr.compound(fn() { jr.get_field(this, "style") }, fn(jv) { jr.bor(jv, jr.get_static("Font", "BOLD")) }, fn(jv) { jr.set_field(this, "style", jv) })
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("i")], fn() {
                        jr.compound(fn() { jr.get_field(this, "style") }, fn(jv) { jr.bor(jv, jr.get_static("Font", "ITALIC")) }, fn(jv) { jr.set_field(this, "style", jv) })
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("color")], fn() {
                        jr.set_field(this, "color", jr.as_i(jr.call_static("GDSwtRichText$Span", "color_1", [l_value])))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("outline")], fn() {
                        jr.set_field(this, "outline", jr.as_i(jr.call_static("GDSwtRichText$Span", "color_1", [l_value])))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("shadow")], fn() {
                        jr.set_field(this, "shadow", jr.as_i(jr.call_static("GDSwtRichText$Span", "color_1", [l_value])))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("font")], fn() {
                        jr.set_field(this, "family", case jr.truth(jr.call(jr.JStr("times"), "equalsIgnoreCase_1", [l_value])) { True -> jr.JStr("Serif") False -> l_value })
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("size")], fn() {
                        jr.set_field(this, "size", jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(512), jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Integer", "parseInt_1", [l_value])])])))
                        jr.brk("")
                    Nil
                }),
                #(False, [jr.JStr("spacing")], fn() {
                        jr.set_field(this, "spacing", jr.as_f(jr.div(jr.call_static("Float", "parseFloat_1", [l_value]), jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(this, "size")]))))
                        jr.brk("")
                    Nil
                }),
                #(True, [], fn() {
                        jr.ret(jr.JBool(False))
                    Nil
                })])
                Nil
                }
                jr.ret(jr.JBool(True))
                Nil
            }, [#(["IllegalArgumentException"], fn(l_invalid) { {
                jr.ret(jr.JBool(False))
                Nil
            } })], fn() { Nil })
        jr.JNull
    })
}

fn c2_m14__attribute(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_text] = jargs
            let l_font = jr.new("Font", [jr.get_field(this, "family"), jr.get_field(this, "style"), jr.get_field(this, "size")])
            jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "FAMILY"), jr.call(l_font, "getFamily_0", []), jr.get_field(this, "begin"), jr.get_field(this, "end")])
            jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "SIZE"), jr.to_f(jr.get_field(this, "size")), jr.get_field(this, "begin"), jr.get_field(this, "end")])
            jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "FOREGROUND"), jr.new("Color", [jr.get_field(this, "color")]), jr.get_field(this, "begin"), jr.get_field(this, "end")])
            case jr.truth(jr.call(l_font, "isBold_0", [])) {
                True -> {
                jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "WEIGHT"), jr.get_static("TextAttribute", "WEIGHT_BOLD"), jr.get_field(this, "begin"), jr.get_field(this, "end")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.call(l_font, "isItalic_0", [])) {
                True -> {
                jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "POSTURE"), jr.get_static("TextAttribute", "POSTURE_OBLIQUE"), jr.get_field(this, "begin"), jr.get_field(this, "end")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.get_field(this, "spacing"), jr.JFloat(0.0))) {
                True -> {
                jr.call(l_text, "addAttribute_4", [jr.get_static("TextAttribute", "TRACKING"), jr.get_field(this, "spacing"), jr.get_field(this, "begin"), jr.get_field(this, "end")])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_base] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "size", jr.as_i(jr.get_field(l_base, "size")))
            jr.set_field(this, "color", jr.as_i(jr.get_field(l_base, "color")))
            jr.set_field(this, "outline", jr.as_i(case jr.truth(jr.gt(jr.get_field(l_base, "outlineWidth"), jr.JInt(0))) { True -> jr.get_field(l_base, "outline") False -> jr.JInt(-1) }))
            jr.set_field(this, "shadow", jr.as_i(case jr.truth(jr.get_field(l_base, "shadow")) { True -> jr.get_field(l_base, "shadowColor") False -> jr.JInt(-1) }))
            jr.set_field(this, "family", jr.get_field(l_base, "family"))
    this
}

fn c2_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "style", jr.as_i(jr.get_field(l_source, "style")))
            jr.set_field(this, "size", jr.as_i(jr.get_field(l_source, "size")))
            jr.set_field(this, "family", jr.get_field(l_source, "family"))
            jr.set_field(this, "color", jr.as_i(jr.get_field(l_source, "color")))
            jr.set_field(this, "spacing", jr.as_f(jr.get_field(l_source, "spacing")))
            jr.set_field(this, "outline", jr.as_i(jr.get_field(l_source, "outline")))
            jr.set_field(this, "shadow", jr.as_i(jr.get_field(l_source, "shadow")))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSwtRichText$Span",
        "org.allbinary.game.init.GDSwtRichText$Span",
        "Object",
        [],
        False,
        [#("begin", jr.JInt(0)), #("end", jr.JInt(0)), #("style", jr.JInt(0)), #("size", jr.JInt(0)), #("color", jr.JInt(0)), #("outline", jr.JInt(0)), #("shadow", jr.JInt(0)), #("spacing", jr.JFloat(0.0)), #("family", jr.JNull)],
        [],
        [
            jr.Method("color_1", ["String"], True, c2_m12__color), 
            jr.Method("apply_1", ["String"], False, c2_m13__apply), 
            jr.Method("attribute_1", ["AttributedString"], False, c2_m14__attribute), 
            jr.Method("jinit_1", ["GDRichText"], False, c2_jinit10), 
            jr.Method("jinit_1", ["GDSwtRichText$Span"], False, c2_jinit11)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDSwtRichText$Line

fn c3_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout, l_start, l_baseline] = jargs
    let l_start = jr.as_i(l_start)
    let l_baseline = jr.as_i(l_baseline)
    jr.super_init("Object", this, [])
    c3_jfields(this)
            jr.set_field(this, "layout", l_layout)
            jr.set_field(this, "start", jr.as_i(l_start))
            jr.set_field(this, "baseline", jr.as_i(l_baseline))
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDSwtRichText$Line",
        "org.allbinary.game.init.GDSwtRichText$Line",
        "Object",
        [],
        False,
        [#("layout", jr.JNull), #("start", jr.JInt(0)), #("baseline", jr.JInt(0))],
        [],
        [
            jr.Method("jinit_3", ["TextLayout", "int", "int"], False, c3_jinit4)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GDSwtRichText$Frame

fn c4_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_style, l_source, l_signature] = jargs
    let l_signature = jr.as_i(l_signature)
    jr.super_init("Object", this, [])
    c4_jfields(this)
            jr.set_field(this, "source", l_source)
            jr.set_field(this, "signature", jr.as_i(l_signature))
            let l_spans = jr.new("ArrayList", [])
            let l_plain = jr.call_static("GDSwtRichText", "parse_3", [l_source, l_style, l_spans])
            jr.set_field(l_style, "drawnStyles", jr.as_i(jr.call(l_spans, "size_0", [])))
            let l_text = jr.new("AttributedString", [case jr.truth(jr.call(l_plain, "isEmpty_0", [])) { True -> jr.JStr(" ") False -> l_plain }])
            jr.for_each_simple(l_spans, fn(l_span) { {
                jr.call(l_span, "attribute_1", [l_text])
                Nil
            } })
            case jr.truth(jr.call(l_plain, "isEmpty_0", [])) {
                True -> {
                jr.call(l_text, "addAttribute_2", [jr.get_static("TextAttribute", "FONT"), jr.new("Font", [jr.get_field(l_style, "family"), jr.get_static("Font", "PLAIN"), jr.get_field(l_style, "size")])])
                Nil
            }
                False -> Nil
            }
            let l_lines = jr.new("ArrayList", [])
            let l_measure = jr.new("LineBreakMeasurer", [jr.call(l_text, "getIterator_0", []), jr.get_static("GDSwtRichText", "CONTEXT")])
            let l_top = jr.cell(jr.as_i(jr.JInt(2)))
            let l_widest = jr.cell(jr.as_i(jr.JInt(1)))
            let l_width_limit = jr.as_i(case jr.truth(jr.gt(jr.get_field(l_style, "wrap"), jr.JInt(0))) { True -> jr.call_static("Math", "min_2", [jr.get_field(l_style, "wrap"), jr.JInt(4096)]) False -> jr.JInt(4096) })
            jr.while_loop("", fn() { case jr.truth(jr.lt(jr.call(l_measure, "getPosition_0", []), jr.call(l_plain, "length_0", []))) { True -> jr.lt(jr.get(l_top), jr.JInt(4096)) False -> jr.JBool(False) } }, fn() {
                let l_first = jr.as_i(jr.call(l_measure, "getPosition_0", []))
                case jr.truth(jr.eq(jr.call(l_plain, "charAt_1", [l_first]), jr.JChar(10))) {
                    True -> {
                    jr.call(l_measure, "setPosition_1", [jr.add(l_first, jr.JInt(1))])
                    jr.compound(fn() { jr.get(l_top) }, fn(jv) { jr.add(jv, jr.get_field(l_style, "size")) }, fn(jv) { jr.set(l_top, jv) })
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_next = jr.as_i(jr.call(l_plain, "indexOf_2", [jr.JChar(10), l_first]))
                let l_layout = jr.call(l_measure, "nextLayout_3", [l_width_limit, case jr.truth(jr.lt(l_next, jr.JInt(0))) { True -> jr.call(l_plain, "length_0", []) False -> l_next }, jr.JBool(False)])
                jr.compound(fn() { jr.get(l_top) }, fn(jv) { jr.add(jv, jr.to_i(jr.call_static("Math", "ceil_1", [jr.call(l_layout, "getAscent_0", [])]))) }, fn(jv) { jr.set(l_top, jv) })
                jr.call(l_lines, "add_1", [jr.new("GDSwtRichText$Line", [l_layout, l_first, jr.get(l_top)])])
                jr.set(l_widest, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_widest), jr.to_i(jr.call_static("Math", "ceil_1", [jr.call(l_layout, "getAdvance_0", [])]))])))
                jr.compound(fn() { jr.get(l_top) }, fn(jv) { jr.add(jv, jr.to_i(jr.call_static("Math", "ceil_1", [jr.add(jr.call(l_layout, "getDescent_0", []), jr.call(l_layout, "getLeading_0", []))]))) }, fn(jv) { jr.set(l_top, jv) })
                case jr.truth(jr.eq(l_next, jr.call(l_measure, "getPosition_0", []))) {
                    True -> {
                    jr.call(l_measure, "setPosition_1", [jr.add(l_next, jr.JInt(1))])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
            jr.set_field(l_style, "drawnLines", jr.as_i(jr.call(l_lines, "size_0", [])))
            jr.set_field(this, "width", jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(4104), jr.add(case jr.truth(jr.gt(jr.get_field(l_style, "wrap"), jr.JInt(0))) { True -> l_width_limit False -> jr.get(l_widest) }, jr.JInt(8))])))
            jr.set_field(this, "height", jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(4104), jr.add(jr.get(l_top), jr.JInt(6))])))
            let l_image = jr.new("BufferedImage", [jr.get_field(this, "width"), jr.get_field(this, "height"), jr.get_static("BufferedImage", "TYPE_INT_ARGB")])
            let l_g = jr.call(l_image, "createGraphics_0", [])
            jr.try_catch(fn() {
                jr.call(l_g, "setRenderingHint_2", [jr.get_static("RenderingHints", "KEY_ANTIALIASING"), jr.get_static("RenderingHints", "VALUE_ANTIALIAS_ON")])
                jr.call(l_g, "setRenderingHint_2", [jr.get_static("RenderingHints", "KEY_TEXT_ANTIALIASING"), jr.get_static("RenderingHints", "VALUE_TEXT_ANTIALIAS_ON")])
                jr.for_each_simple(l_lines, fn(l_line) { {
                    let l_layout = jr.get_field(l_line, "layout")
                    let l_spare = jr.as_f(jr.sub(jr.sub(jr.get_field(this, "width"), jr.JInt(8)), jr.call(l_layout, "getAdvance_0", [])))
                    let l_x = jr.as_f(jr.add(jr.JInt(2), case jr.truth(jr.call(jr.JStr("center"), "equals_1", [jr.get_field(l_style, "align")])) { True -> jr.div(l_spare, jr.JFloat(2.0)) False -> case jr.truth(jr.call(jr.JStr("right"), "equals_1", [jr.get_field(l_style, "align")])) { True -> l_spare False -> jr.JInt(0) } }))
                    let l_position = jr.call_static("AffineTransform", "getTranslateInstance_2", [l_x, jr.get_field(l_line, "baseline")])
                    jr.for_each("", l_spans, fn(l_span) { {
                        case jr.truth(case jr.truth(jr.lt(jr.get_field(l_span, "shadow"), jr.JInt(0))) { True -> jr.lt(jr.get_field(l_span, "outline"), jr.JInt(0)) False -> jr.JBool(False) }) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_start = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(l_span, "begin"), jr.get_field(l_line, "start"))]))
                        let l_end = jr.as_i(jr.call_static("Math", "min_2", [jr.call(l_layout, "getCharacterCount_0", []), jr.sub(jr.get_field(l_span, "end"), jr.get_field(l_line, "start"))]))
                        case jr.truth(jr.ge(l_start, l_end)) {
                            True -> {
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        let l_glyphs = jr.call(l_layout, "getOutline_1", [l_position])
                        let l_selection = jr.call(l_position, "createTransformedShape_1", [jr.call(l_layout, "getLogicalHighlightShape_2", [l_start, l_end])])
                        jr.call(l_g, "setClip_1", [l_selection])
                        case jr.truth(jr.ge(jr.get_field(l_span, "shadow"), jr.JInt(0))) {
                            True -> {
                            let l_distance = jr.as_i(case jr.truth(jr.get_field(l_style, "markup")) { True -> jr.JInt(2) False -> jr.get_field(l_style, "distance") })
                            let l_angle = jr.as_d(case jr.truth(jr.get_field(l_style, "markup")) { True -> jr.div(jr.get_static("Math", "PI"), jr.JDouble(4.0)) False -> jr.call_static("Math", "toRadians_1", [jr.get_field(l_style, "direction")]) })
                            let l_shadow = jr.call_static("AffineTransform", "getTranslateInstance_2", [jr.mul(jr.to_d(l_distance), jr.call_static("Math", "cos_1", [l_angle])), jr.mul(jr.to_d(l_distance), jr.call_static("Math", "sin_1", [l_angle]))])
                            jr.call(l_g, "setColor_1", [jr.new("Color", [jr.get_field(l_span, "shadow")])])
                            jr.call(l_g, "fill_1", [jr.call(l_shadow, "createTransformedShape_1", [l_glyphs])])
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(jr.ge(jr.get_field(l_span, "outline"), jr.JInt(0))) {
                            True -> {
                            jr.call(l_g, "setColor_1", [jr.new("Color", [jr.get_field(l_span, "outline")])])
                            jr.call(l_g, "setStroke_1", [jr.new("BasicStroke", [jr.mul(jr.call_static("Math", "max_2", [jr.JInt(1), jr.get_field(l_style, "outlineWidth")]), jr.JFloat(2.0))])])
                            jr.call(l_g, "draw_1", [l_glyphs])
                            Nil
                        }
                            False -> Nil
                        }
                        jr.call(l_g, "setClip_1", [jr.JNull])
                        Nil
                    } })
                    jr.call(l_layout, "draw_3", [l_g, l_x, jr.get_field(l_line, "baseline")])
                    Nil
                } })
                Nil
            }, [], fn() {
                jr.call(l_g, "dispose_0", [])
                Nil
            })
            jr.set_field(this, "pixels", jr.call(jr.call(jr.call(l_image, "getRaster_0", []), "getDataBuffer_0", []), "getData_0", []))
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GDSwtRichText$Frame",
        "org.allbinary.game.init.GDSwtRichText$Frame",
        "Object",
        [],
        False,
        [#("source", jr.JNull), #("signature", jr.JInt(0)), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("pixels", jr.JNull)],
        [],
        [
            jr.Method("jinit_3", ["GDRichText", "String", "int"], False, c4_jinit6)],
        c4_jfields,
        c4_jclinit,
    )
}

