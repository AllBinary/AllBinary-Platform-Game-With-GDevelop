// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDBitmapText

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "glyphs", jr.new("HashMap", []))
    jr.set_field(this, "atlas", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "mask", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "text", jr.JStr(""))
    jr.set_field(this, "recolor", jr.JBool(True))
    jr.set_field(this, "outlined", jr.JStr(""))
    jr.set_field(this, "buttonPixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDBitmapText", "EMPTY", jr.new("GDBitmapText", []))
    jr.JNull
}

fn c1_m19__buttonoutline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_thickness, l_color] = jargs
    let l_thickness = jr.as_i(l_thickness)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDBitmapText", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_edge = jr.as_i(case jr.truth(case jr.truth(jr.gt(l_thickness, jr.JInt(0))) { True -> jr.not(jr.call(l_color, "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.call_static("GDRichText", "rgb_1", [l_color]) False -> jr.JInt(0) })
            case jr.truth(case jr.truth(jr.eq(jr.get_field(this, "buttonThickness"), l_thickness)) { True -> jr.eq(jr.get_field(this, "buttonColor"), l_edge) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "buttonThickness", jr.as_i(l_thickness))
            jr.set_field(this, "buttonColor", jr.as_i(l_edge))
            jr.set_field(this, "recolor", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m22__text(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "text")
}

fn c1_m23__tint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "tint"))
}

fn c1_m24__width(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "width"))
}

fn c1_m25__height(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "height"))
}

fn c1_m26__settint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    let l_color = jr.as_i(l_color)
        case jr.truth(case jr.truth(jr.ne(this, jr.get_static("GDBitmapText", "EMPTY"))) { True -> jr.ne(jr.get_field(this, "tint"), l_color) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "tint", jr.as_i(l_color))
            jr.set_field(this, "recolor", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m27__wordwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start] = jargs
    let l_start = jr.as_i(l_start)
        let l_length = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_i = jr.cell(jr.as_i(l_start))
            jr.for_simple(fn() { case jr.truth(jr.lt(jr.get(l_i), jr.call(jr.get_field(this, "text"), "length_0", []))) { True -> jr.not(jr.call_static("Character", "isWhitespace_1", [jr.call(jr.get_field(this, "text"), "charAt_1", [jr.get(l_i)])])) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_glyph = jr.call(jr.get_field(this, "glyphs"), "get_1", [jr.to_i(jr.call(jr.get_field(this, "text"), "charAt_1", [jr.get(l_i)]))])
            case jr.truth(jr.ne(l_glyph, jr.JNull)) {
                True -> {
                jr.compound(fn() { jr.get(l_length) }, fn(jv) { jr.add(jv, jr.aget(l_glyph, jr.JInt(6))) }, fn(jv) { jr.set(l_length, jv) })
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.as_i(jr.get(l_length))
}

fn c1_m28__colorglyphs(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_symbols, l_rgb] = jargs
    let l_rgb = jr.as_i(l_rgb)
        jr.set_field(this, "outlined", case jr.truth(jr.eq(jr.band(l_rgb, jr.JInt(jr.wrap_i(0xffffff))), jr.JInt(jr.wrap_i(0xffffff)))) { True -> l_symbols False -> jr.JStr("") })
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_symbols, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_glyph = jr.call(jr.get_field(this, "glyphs"), "get_1", [jr.to_i(jr.call(l_symbols, "charAt_1", [jr.get(l_i)]))])
            case jr.truth(jr.eq(l_glyph, jr.JNull)) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            {
                let l_y = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.aget(l_glyph, jr.JInt(3))) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
                let l_start = jr.as_i(jr.add(jr.mul(jr.add(jr.aget(l_glyph, jr.JInt(1)), jr.get(l_y)), jr.get_field(this, "atlasWidth")), jr.aget(l_glyph, jr.JInt(0))))
                {
                    let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_x), jr.aget(l_glyph, jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                    jr.aset(jr.get_field(this, "atlas"), jr.add(l_start, jr.get(l_x)), jr.as_i(jr.bor(jr.band(jr.aget(jr.get_field(this, "atlas"), jr.add(l_start, jr.get(l_x))), jr.JInt(jr.wrap_i(0xff000000))), jr.band(l_rgb, jr.JInt(jr.wrap_i(0xffffff))))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m29__settext(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(this, jr.get_static("GDBitmapText", "EMPTY"))) { True -> jr.JBool(True) False -> jr.call(jr.get_field(this, "text"), "equals_1", [l_value]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "text", l_value)
            let l_max_width = jr.cell(jr.as_i(jr.JInt(0)))
            {
            let l_pass = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_pass), jr.JInt(2)) }, fn() { jr.incr(fn() { jr.get(l_pass) }, fn(jv) { jr.set(l_pass, jv) }, 1, True) Nil }, fn() {
            let l_x = jr.cell(jr.as_i(jr.JInt(0)))
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_value, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_letter = jr.as_c(jr.call(l_value, "charAt_1", [jr.get(l_i)]))
                case jr.truth(jr.eq(l_letter, jr.JChar(10))) {
                    True -> {
                    jr.set(l_x, jr.as_i(jr.JInt(0)))
                    jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get_field(this, "lineHeight")) }, fn(jv) { jr.set(l_y, jv) })
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_glyph = jr.call(jr.get_field(this, "glyphs"), "get_1", [jr.to_i(l_letter)])
                case jr.truth(jr.eq(l_glyph, jr.JNull)) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "wrap"), jr.JInt(0))) { True -> jr.gt(jr.get(l_x), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get(l_i), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isWhitespace_1", [jr.call(l_value, "charAt_1", [jr.sub(jr.get(l_i), jr.JInt(1))])]) False -> jr.JBool(False) }) { True -> jr.gt(jr.mul(jr.to_d(jr.add(jr.get(l_x), jr.call(this, "wordWidth_1", [jr.get(l_i)]))), jr.get_field(this, "scale")), jr.to_d(jr.get_field(this, "wrap"))) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set(l_x, jr.as_i(jr.JInt(0)))
                    jr.compound(fn() { jr.get(l_y) }, fn(jv) { jr.add(jv, jr.get_field(this, "lineHeight")) }, fn(jv) { jr.set(l_y, jv) })
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.eq(jr.get(l_pass), jr.JInt(1))) {
                    True -> {
                    case jr.truth(jr.ge(jr.call(jr.get_field(this, "outlined"), "indexOf_1", [l_letter]), jr.JInt(0))) {
                        True -> {
                        jr.call(this, "outline_3", [l_glyph, jr.add(jr.get(l_x), jr.aget(l_glyph, jr.JInt(4))), jr.add(jr.get(l_y), jr.aget(l_glyph, jr.JInt(5)))])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "drawGlyph_3", [l_glyph, jr.add(jr.get(l_x), jr.aget(l_glyph, jr.JInt(4))), jr.add(jr.get(l_y), jr.aget(l_glyph, jr.JInt(5)))])
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_max_width, jr.as_i(jr.call_static("Math", "max_2", [jr.get(l_max_width), jr.add(jr.add(jr.get(l_x), jr.aget(l_glyph, jr.JInt(4))), jr.aget(l_glyph, jr.JInt(2)))])))
                jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.aget(l_glyph, jr.JInt(6))) }, fn(jv) { jr.set(l_x, jv) })
                Nil
            })
                Nil
            }
            case jr.truth(jr.eq(jr.get(l_pass), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "width", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.mul(jr.to_d(jr.get(l_max_width)), jr.get_field(this, "scale"))]))])))
                jr.set_field(this, "height", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.mul(jr.to_d(jr.add(jr.get(l_y), jr.get_field(this, "lineHeight"))), jr.get_field(this, "scale"))]))])))
                jr.set_field(this, "mask", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
                jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.alen(jr.get_field(this, "mask"))]))
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
            jr.set_field(this, "recolor", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m30__drawglyph(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_glyph, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_left = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_dx), jr.get_field(this, "scale"))])))
        let l_top = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(l_dy), jr.get_field(this, "scale"))])))
        {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { case jr.truth(jr.lt(jr.to_d(jr.get(l_y)), jr.mul(jr.to_d(jr.aget(l_glyph, jr.JInt(3))), jr.get_field(this, "scale")))) { True -> jr.lt(jr.add(l_top, jr.get(l_y)), jr.get_field(this, "height")) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.lt(jr.add(l_top, jr.get(l_y)), jr.JInt(0))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { case jr.truth(jr.lt(jr.to_d(jr.get(l_x)), jr.mul(jr.to_d(jr.aget(l_glyph, jr.JInt(2))), jr.get_field(this, "scale")))) { True -> jr.lt(jr.add(l_left, jr.get(l_x)), jr.get_field(this, "width")) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.lt(jr.add(l_left, jr.get(l_x)), jr.JInt(0))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_pixel = jr.as_i(jr.aget(jr.get_field(this, "atlas"), jr.add(jr.add(jr.mul(jr.add(jr.aget(l_glyph, jr.JInt(1)), jr.to_i(jr.div(jr.to_d(jr.get(l_y)), jr.get_field(this, "scale")))), jr.get_field(this, "atlasWidth")), jr.aget(l_glyph, jr.JInt(0))), jr.to_i(jr.div(jr.to_d(jr.get(l_x)), jr.get_field(this, "scale"))))))
                case jr.truth(jr.ne(jr.ushr(l_pixel, jr.JInt(24)), jr.JInt(0))) {
                    True -> {
                    jr.aset(jr.get_field(this, "mask"), jr.add(jr.add(jr.mul(jr.add(l_top, jr.get(l_y)), jr.get_field(this, "width")), l_left), jr.get(l_x)), jr.as_i(l_pixel))
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m31__outline(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_glyph, l_dx, l_dy] = jargs
    let l_dx = jr.as_i(l_dx)
    let l_dy = jr.as_i(l_dy)
        let l_left = jr.as_i(jr.to_i(jr.mul(jr.to_d(l_dx), jr.get_field(this, "scale"))))
        let l_top = jr.as_i(jr.to_i(jr.mul(jr.to_d(l_dy), jr.get_field(this, "scale"))))
        {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.to_d(jr.get(l_y)), jr.mul(jr.to_d(jr.aget(l_glyph, jr.JInt(3))), jr.get_field(this, "scale"))) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.to_d(jr.get(l_x)), jr.mul(jr.to_d(jr.aget(l_glyph, jr.JInt(2))), jr.get_field(this, "scale"))) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_pixel = jr.as_i(jr.aget(jr.get_field(this, "atlas"), jr.add(jr.add(jr.mul(jr.add(jr.aget(l_glyph, jr.JInt(1)), jr.to_i(jr.div(jr.to_d(jr.get(l_y)), jr.get_field(this, "scale")))), jr.get_field(this, "atlasWidth")), jr.aget(l_glyph, jr.JInt(0))), jr.to_i(jr.div(jr.to_d(jr.get(l_x)), jr.get_field(this, "scale"))))))
                case jr.truth(jr.lt(jr.ushr(l_pixel, jr.JInt(24)), jr.JInt(128))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                {
                    let l_row = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.add(l_top, jr.get(l_y)), jr.JInt(1))])))
                    jr.for_simple(fn() { jr.le(jr.get(l_row), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), jr.JInt(1)), jr.add(jr.add(l_top, jr.get(l_y)), jr.JInt(1))])) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                    {
                        let l_col = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.add(l_left, jr.get(l_x)), jr.JInt(1))])))
                        jr.for_simple(fn() { jr.le(jr.get(l_col), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), jr.JInt(1)), jr.add(jr.add(l_left, jr.get(l_x)), jr.JInt(1))])) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                        let l_index = jr.as_i(jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col)))
                        case jr.truth(jr.eq(jr.aget(jr.get_field(this, "mask"), l_index), jr.JInt(0))) {
                            True -> {
                            jr.aset(jr.get_field(this, "mask"), l_index, jr.as_i(jr.JInt(jr.wrap_i(0xff202020))))
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    })
                        Nil
                    }
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m32__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "pixels")), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.get_field(this, "recolor")) {
            True -> {
            case jr.truth(case jr.truth(jr.gt(jr.get_field(this, "buttonThickness"), jr.JInt(0))) { True -> jr.ne(jr.alen(jr.get_field(this, "buttonPixels")), jr.alen(jr.get_field(this, "mask"))) False -> jr.JBool(False) }) {
                True -> {
                jr.set_field(this, "buttonPixels", jr.new_array("I", 1, [jr.alen(jr.get_field(this, "mask"))]))
                Nil
            }
                False -> Nil
            }
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "mask"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_pixel = jr.as_i(jr.aget(jr.get_field(this, "mask"), jr.get(l_i)))
                case jr.truth(jr.gt(jr.get_field(this, "buttonThickness"), jr.JInt(0))) {
                    True -> {
                    jr.aset(jr.get_field(this, "buttonPixels"), jr.get(l_i), jr.as_i(jr.bor(jr.band(l_pixel, jr.JInt(jr.wrap_i(0xff000000))), jr.band(jr.get_field(this, "buttonColor"), jr.JInt(jr.wrap_i(0xffffff))))))
                    Nil
                }
                    False -> Nil
                }
                let l_red = jr.as_i(jr.div(jr.mul(jr.band(jr.ushr(l_pixel, jr.JInt(16)), jr.JInt(255)), jr.band(jr.ushr(jr.get_field(this, "tint"), jr.JInt(16)), jr.JInt(255))), jr.JInt(255)))
                let l_green = jr.as_i(jr.div(jr.mul(jr.band(jr.ushr(l_pixel, jr.JInt(8)), jr.JInt(255)), jr.band(jr.ushr(jr.get_field(this, "tint"), jr.JInt(8)), jr.JInt(255))), jr.JInt(255)))
                let l_blue = jr.as_i(jr.div(jr.mul(jr.band(l_pixel, jr.JInt(255)), jr.band(jr.get_field(this, "tint"), jr.JInt(255))), jr.JInt(255)))
                jr.aset(jr.get_field(this, "pixels"), jr.get(l_i), jr.as_i(jr.bor(jr.bor(jr.bor(jr.band(l_pixel, jr.JInt(jr.wrap_i(0xff000000))), jr.shl(l_red, jr.JInt(16))), jr.shl(l_green, jr.JInt(8))), l_blue)))
                Nil
            })
                Nil
            }
            jr.set_field(this, "recolor", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.gt(jr.get_field(this, "buttonThickness"), jr.JInt(0))) {
            True -> {
            {
                let l_step = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_step), jr.JInt(16)) }, fn() { jr.incr(fn() { jr.get(l_step) }, fn(jv) { jr.set(l_step, jv) }, 1, True) Nil }, fn() {
                let l_dx = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "buttonThickness")), jr.call_static("Math", "cos_1", [jr.div(jr.mul(jr.to_d(jr.get(l_step)), jr.get_static("Math", "PI")), jr.JDouble(8.0))]))])))
                let l_dy = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.to_d(jr.get_field(this, "buttonThickness")), jr.call_static("Math", "sin_1", [jr.div(jr.mul(jr.to_d(jr.get(l_step)), jr.get_static("Math", "PI")), jr.JDouble(8.0))]))])))
                jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "buttonPixels"), jr.JInt(0), jr.get_field(this, "width"), jr.add(l_x, l_dx), jr.add(l_y, l_dy), jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.JInt(0), jr.get_field(this, "width"), l_x, l_y, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])
        jr.JNull
    })
}

fn c1_jinit20(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit21(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_asset, l_metrics, l_scale, l_wrap, l_tint, l_initial] = jargs
    let l_scale = jr.as_d(l_scale)
    let l_wrap = jr.as_i(l_wrap)
    let l_tint = jr.as_i(l_tint)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_image = jr.call_static("GDWorldImage", "load_1", [l_asset])
        jr.set_field(this, "atlasWidth", jr.as_i(jr.call(l_image, "getWidth_0", [])))
        jr.set_field(this, "atlas", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "atlasWidth"), jr.call(l_image, "getHeight_0", []))]))
        jr.call(l_image, "getRGB_7", [jr.get_field(this, "atlas"), jr.JInt(0), jr.get_field(this, "atlasWidth"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "atlasWidth"), jr.call(l_image, "getHeight_0", [])])
        jr.set_field(this, "scale", jr.as_d(l_scale))
        jr.set_field(this, "wrap", jr.as_i(l_wrap))
        jr.set_field(this, "tint", jr.as_i(l_tint))
        let l_fields = jr.call(l_metrics, "split_1", [jr.JStr(",")])
        jr.set_field(this, "lineHeight", jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.aget(l_fields, jr.JInt(0))])))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.add(jr.get(l_i), jr.JInt(7)), jr.alen(l_fields)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(8)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            let l_glyph = jr.new_array("I", 1, [jr.JInt(7)])
            {
                let l_k = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_k), jr.JInt(7)) }, fn() { jr.incr(fn() { jr.get(l_k) }, fn(jv) { jr.set(l_k, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_glyph, jr.get(l_k), jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.aget(l_fields, jr.add(jr.add(jr.get(l_i), jr.get(l_k)), jr.JInt(1)))])))
                Nil
            })
                Nil
            }
            jr.call(jr.get_field(this, "glyphs"), "put_2", [jr.call_static("Integer", "parseInt_1", [jr.aget(l_fields, jr.get(l_i))]), l_glyph])
            Nil
        })
            Nil
        }
        let l_value = jr.new("StringBuilder", [])
        case jr.truth(jr.not(jr.call(l_initial, "isEmpty_0", []))) {
            True -> {
            jr.for_each_simple(jr.call(l_initial, "split_1", [jr.JStr(",")]), fn(l_code) { {
                jr.call(l_value, "append_1", [jr.to_c(jr.call_static("Integer", "parseInt_1", [l_code]))])
                Nil
            } })
            Nil
        }
            False -> Nil
        }
        jr.call(this, "setText_1", [jr.call(l_value, "toString_0", [])])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDBitmapText",
        "org.allbinary.game.layer.GDBitmapText",
        "Object",
        [],
        False,
        [#("glyphs", jr.JNull), #("lineHeight", jr.JInt(0)), #("wrap", jr.JInt(0)), #("atlasWidth", jr.JInt(0)), #("scale", jr.JDouble(0.0)), #("atlas", jr.JNull), #("pixels", jr.JNull), #("mask", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("tint", jr.JInt(0)), #("text", jr.JNull), #("recolor", jr.JBool(False)), #("outlined", jr.JNull), #("buttonThickness", jr.JInt(0)), #("buttonColor", jr.JInt(0)), #("buttonPixels", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("buttonOutline_2", ["int", "String"], False, c1_m19__buttonoutline), 
            jr.Method("text_0", [], False, c1_m22__text), 
            jr.Method("tint_0", [], False, c1_m23__tint), 
            jr.Method("width_0", [], False, c1_m24__width), 
            jr.Method("height_0", [], False, c1_m25__height), 
            jr.Method("setTint_1", ["int"], False, c1_m26__settint), 
            jr.Method("wordWidth_1", ["int"], False, c1_m27__wordwidth), 
            jr.Method("colorGlyphs_2", ["String", "int"], False, c1_m28__colorglyphs), 
            jr.Method("setText_1", ["String"], False, c1_m29__settext), 
            jr.Method("drawGlyph_3", ["intArr", "int", "int"], False, c1_m30__drawglyph), 
            jr.Method("outline_3", ["intArr", "int", "int"], False, c1_m31__outline), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m32__paint), 
            jr.Method("jinit_0", [], False, c1_jinit20), 
            jr.Method("jinit_6", ["String", "String", "double", "int", "int", "String"], False, c1_jinit21)],
        c1_jfields,
        c1_jclinit,
    )
}

