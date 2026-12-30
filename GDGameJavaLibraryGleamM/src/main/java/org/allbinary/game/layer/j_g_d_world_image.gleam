// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDWorldImage

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "original", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "rotated", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "lastAngle", jr.as_i(jr.JInt(-1)))
    jr.set_field(this, "panelPixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "panelBorders", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "lastAlpha", jr.as_i(jr.JInt(255)))
    jr.set_field(this, "translucent", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "repeated", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.set_field(this, "lastTint", jr.as_i(jr.JInt(jr.wrap_i(0xffffffff))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDWorldImage", "loader", jr.new("GDWorldImage$Source", []))
    jr.JNull
}

fn c1_m6__setframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pixels] = jargs
        case jr.truth(jr.ne(jr.alen(l_pixels), jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height")))) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Incorrect frame dimensions")]))
            Nil
        }
            False -> Nil
        }
        case jr.truth(jr.ne(jr.alen(jr.get_field(this, "original")), jr.alen(l_pixels))) {
            True -> {
            jr.set_field(this, "original", jr.new_array("I", 1, [jr.alen(l_pixels)]))
            Nil
        }
            False -> Nil
        }
        jr.call_static("System", "arraycopy_5", [l_pixels, jr.JInt(0), jr.get_field(this, "original"), jr.JInt(0), jr.alen(l_pixels)])
        jr.set_field(this, "suppliedFrame", jr.JBool(True))
        jr.set_field(this, "lastAngle", jr.as_i(jr.JInt(-1)))
    jr.JNull
}

fn c1_m13__install(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_loader] = jargs
        jr.set_static("GDWorldImage", "loader", l_loader)
    jr.JNull
}

fn c1_m14__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    jr.call(jr.get_static("GDWorldImage", "loader"), "load_1", [l_resource])
}

fn c1_m16__getsource(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "source")
}

fn c1_m18__filter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_amount, l_color] = jargs
    let l_amount = jr.as_i(l_amount)
    let l_color = jr.as_i(l_color)
        let l_pixels = jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))])
        let l_result = jr.new_array("I", 1, [jr.alen(l_pixels)])
        jr.call(jr.get_field(this, "source"), "getRGB_7", [l_pixels, jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
        let l_size = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "min_2", [l_amount, jr.call_static("Math", "max_2", [jr.get_field(this, "width"), jr.get_field(this, "height")])])]))
        let l_pixelate = jr.call(l_type, "equals_1", [jr.JStr("Pixelate")])
        {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.get_field(this, "height")) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.lt(jr.get(l_x), jr.get_field(this, "width")) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_index = jr.as_i(jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "width")), jr.get(l_x)))
                case jr.truth(l_pixelate) {
                    True -> {
                    let l_sx = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), jr.JInt(1)), jr.add(jr.mul(jr.div(jr.get(l_x), l_size), l_size), jr.div(l_size, jr.JInt(2)))]))
                    let l_sy = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), jr.JInt(1)), jr.add(jr.mul(jr.div(jr.get(l_y), l_size), l_size), jr.div(l_size, jr.JInt(2)))]))
                    jr.aset(l_result, l_index, jr.as_i(jr.aget(l_pixels, jr.add(jr.mul(l_sy, jr.get_field(this, "width")), l_sx))))
                    Nil
                }
                    False -> {
                    jr.aset(l_result, l_index, jr.as_i(jr.aget(l_pixels, l_index)))
                    case jr.truth(jr.gt(jr.ushr(jr.aget(l_pixels, l_index), jr.JInt(24)), jr.JInt(0))) {
                        True -> {
                        jr.cont("")
                        Nil
                    }
                        False -> Nil
                    }
                    {
                        let l_row = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get(l_y), l_size)])))
                        jr.for_loop("", fn() { jr.le(jr.get(l_row), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "height"), jr.JInt(1)), jr.add(jr.get(l_y), l_size)])) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                        {
                            let l_col = jr.cell(jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get(l_x), l_size)])))
                            jr.for_loop("", fn() { jr.le(jr.get(l_col), jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "width"), jr.JInt(1)), jr.add(jr.get(l_x), l_size)])) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                            case jr.truth(case jr.truth(jr.le(jr.add(jr.mul(jr.sub(jr.get(l_col), jr.get(l_x)), jr.sub(jr.get(l_col), jr.get(l_x))), jr.mul(jr.sub(jr.get(l_row), jr.get(l_y)), jr.sub(jr.get(l_row), jr.get(l_y)))), jr.mul(l_size, l_size))) { True -> jr.gt(jr.ushr(jr.aget(l_pixels, jr.add(jr.mul(jr.get(l_row), jr.get_field(this, "width")), jr.get(l_col))), jr.JInt(24)), jr.JInt(0)) False -> jr.JBool(False) }) {
                                True -> {
                                jr.aset(l_result, l_index, jr.as_i(l_color))
                                jr.brk("")
                                Nil
                            }
                                False -> Nil
                            }
                            Nil
                        })
                            Nil
                        }
                        case jr.truth(jr.eq(jr.aget(l_result, l_index), l_color)) {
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
                    Nil
                }
                }
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.new("GDWorldImage", [jr.call_static("MidpImage", "createRGBImage_4", [l_result, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])])
}

fn c1_m19__panelcoordinate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position, l_span, l_source_span, l_start, l_end, l_tiled] = jargs
    let l_position = jr.as_i(l_position)
    let l_span = jr.as_i(l_span)
    let l_source_span = jr.as_i(l_source_span)
    let l_start = jr.as_i(l_start)
    let l_end = jr.as_i(l_end)
    jr.method(fn() {
            let l_first = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [l_start, jr.call_static("Math", "min_2", [l_source_span, l_span])])]))
            let l_last = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [l_end, jr.sub(jr.call_static("Math", "min_2", [l_source_span, l_span]), l_first)])]))
            case jr.truth(jr.lt(l_position, l_first)) {
            True -> {
            jr.ret(jr.as_i(l_position))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ge(l_position, jr.sub(l_span, l_last))) {
            True -> {
            jr.ret(jr.as_i(jr.sub(l_source_span, jr.sub(l_span, l_position))))
            Nil
        }
            False -> Nil
        }
            let l_center = jr.as_i(jr.sub(jr.sub(l_source_span, l_first), l_last))
            case jr.truth(jr.le(l_center, jr.JInt(0))) {
            True -> {
            jr.ret(jr.as_i(jr.call_static("Math", "min_2", [l_first, jr.sub(l_source_span, jr.JInt(1))])))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.add(l_first, case jr.truth(l_tiled) { True -> jr.rem(jr.sub(l_position, l_first), l_center) False -> jr.div(jr.mul(jr.sub(l_position, l_first), l_center), jr.sub(jr.sub(l_span, l_first), l_last)) })))
        jr.JNull
    })
}

fn c1_m25__panel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_w, l_h, l_borders, l_tiled] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.le(l_w, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_h, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.gt(jr.mul(jr.to_j(l_w), jr.to_j(l_h)), jr.JLong(4194304)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "panelWidth"), l_w)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "panelHeight"), l_h) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "panelBorders"), l_borders) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "tiledPanel"), l_tiled) }) {
            True -> {
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "original")), jr.JInt(0))) {
                True -> {
                jr.set_field(this, "original", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
                jr.call(jr.get_field(this, "source"), "getRGB_7", [jr.get_field(this, "original"), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "panelPixels")), jr.mul(l_w, l_h))) {
                True -> {
                jr.set_field(this, "panelPixels", jr.new_array("I", 1, [jr.mul(l_w, l_h)]))
                Nil
            }
                False -> Nil
            }
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_h) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                let l_sy = jr.as_i(jr.call_static("GDWorldImage", "panelCoordinate_6", [jr.get(l_row), l_h, jr.get_field(this, "height"), jr.aget(l_borders, jr.JInt(1)), jr.aget(l_borders, jr.JInt(3)), l_tiled]))
                {
                    let l_col = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), l_w) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_sx = jr.as_i(jr.call_static("GDWorldImage", "panelCoordinate_6", [jr.get(l_col), l_w, jr.get_field(this, "width"), jr.aget(l_borders, jr.JInt(0)), jr.aget(l_borders, jr.JInt(2)), l_tiled]))
                    jr.aset(jr.get_field(this, "panelPixels"), jr.add(jr.mul(jr.get(l_row), l_w), jr.get(l_col)), jr.as_i(jr.aget(jr.get_field(this, "original"), jr.add(jr.mul(l_sy, jr.get_field(this, "width")), l_sx))))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.set_field(this, "panelWidth", jr.as_i(l_w))
            jr.set_field(this, "panelHeight", jr.as_i(l_h))
            jr.set_field(this, "panelBorders", l_borders)
            jr.set_field(this, "tiledPanel", l_tiled)
            Nil
        }
            False -> Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "panelPixels"), jr.JInt(0), l_w, l_x, l_y, l_w, l_h, jr.JBool(True)])
        jr.JNull
    })
}

fn c1_m28__tileimage(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_opacity] = jargs
    let l_opacity = jr.as_i(l_opacity)
    jr.method(fn() {
            case jr.truth(jr.ge(l_opacity, jr.JInt(255))) {
            True -> {
            jr.ret(jr.get_field(this, "source"))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.get_field(this, "lastAlpha"), l_opacity)) {
            True -> {
            let l_tinted = jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))])
            jr.call(jr.get_field(this, "source"), "getRGB_7", [l_tinted, jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_tinted)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_alpha = jr.as_i(jr.div(jr.mul(jr.ushr(jr.aget(l_tinted, jr.get(l_i)), jr.JInt(24)), l_opacity), jr.JInt(255)))
                jr.aset(l_tinted, jr.get(l_i), jr.as_i(jr.bor(jr.band(jr.aget(l_tinted, jr.get(l_i)), jr.JInt(jr.wrap_i(0xffffff))), jr.shl(l_alpha, jr.JInt(24)))))
                Nil
            })
                Nil
            }
            jr.set_field(this, "translucent", jr.array_of("L", [jr.call_static("MidpImage", "createRGBImage_4", [l_tinted, jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JBool(True)])]))
            jr.set_field(this, "lastAlpha", jr.as_i(l_opacity))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.aget(jr.get_field(this, "translucent"), jr.JInt(0)))
        jr.JNull
    })
}

fn c1_m30__repeatedtile(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.alen(jr.get_field(this, "repeated")), jr.JInt(0))) {
            True -> {
            let l_width = jr.as_i(jr.mul(jr.div(jr.JInt(256), jr.get_field(this, "width")), jr.get_field(this, "width")))
            let l_height = jr.as_i(jr.mul(jr.div(jr.JInt(256), jr.get_field(this, "height")), jr.get_field(this, "height")))
            let l_source_pixels = jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))])
            jr.call(jr.get_field(this, "source"), "getRGB_7", [l_source_pixels, jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
            let l_pixels = jr.new_array("I", 1, [jr.mul(l_width, l_height)])
            {
                let l_y = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_y), l_height) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
                {
                    let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_x), l_width) }, fn() { jr.compound(fn() { jr.get(l_x) }, fn(jv) { jr.add(jv, jr.get_field(this, "width")) }, fn(jv) { jr.set(l_x, jv) }) Nil }, fn() {
                    jr.call_static("System", "arraycopy_5", [l_source_pixels, jr.mul(jr.rem(jr.get(l_y), jr.get_field(this, "height")), jr.get_field(this, "width")), l_pixels, jr.add(jr.mul(jr.get(l_y), l_width), jr.get(l_x)), jr.get_field(this, "width")])
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.set_field(this, "repeated", jr.array_of("L", [jr.call_static("MidpImage", "createRGBImage_4", [l_pixels, l_width, l_height, jr.JBool(True)])]))
            Nil
        }
            False -> Nil
        }
    jr.aget(jr.get_field(this, "repeated"), jr.JInt(0))
}

fn c1_m31__tile(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_w, l_h, l_offset_x, l_offset_y, l_opacity] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    let l_offset_x = jr.as_i(l_offset_x)
    let l_offset_y = jr.as_i(l_offset_y)
    let l_opacity = jr.as_i(l_opacity)
    jr.method(fn() {
            case jr.truth(jr.le(l_opacity, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_repeat = case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.not(jr.get_field(this, "suppliedFrame"))) { True -> jr.ge(l_opacity, jr.JInt(255)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(this, "width"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.gt(jr.get_field(this, "height"), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.le(jr.get_field(this, "width"), jr.JInt(128)) False -> jr.JBool(False) }) { True -> jr.le(jr.get_field(this, "height"), jr.JInt(128)) False -> jr.JBool(False) }) { True -> jr.gt(jr.mul(jr.to_j(l_w), jr.to_j(l_h)), jr.mul(jr.JLong(256), jr.JLong(256))) False -> jr.JBool(False) }
            let l_tile = case jr.truth(jr.get_field(this, "suppliedFrame")) { True -> jr.get_field(this, "source") False -> case jr.truth(l_repeat) { True -> jr.call(this, "repeatedTile_0", []) False -> jr.call(this, "tileImage_1", [l_opacity]) } }
            let l_tile_width = jr.as_i(jr.call(l_tile, "getWidth_0", []))
            let l_tile_height = jr.as_i(jr.call(l_tile, "getHeight_0", []))
            let l_left = jr.as_i(jr.call_static("Math", "max_2", [l_x, jr.call(l_graphics, "getClipX_0", [])]))
            let l_top = jr.as_i(jr.call_static("Math", "max_2", [l_y, jr.call(l_graphics, "getClipY_0", [])]))
            let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_x, l_w), jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", []))]))
            let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_y, l_h), jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", []))]))
            {
            let l_row = jr.cell(jr.as_i(l_top))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), l_bottom) }, fn() { Nil }, fn() {
            let l_sy = jr.as_i(jr.call_static("Math", "floorMod_2", [jr.add(jr.sub(jr.get(l_row), l_y), l_offset_y), l_tile_height]))
            let l_rows = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(l_tile_height, l_sy), jr.sub(l_bottom, jr.get(l_row))]))
            {
                let l_col = jr.cell(jr.as_i(l_left))
                jr.for_simple(fn() { jr.lt(jr.get(l_col), l_right) }, fn() { Nil }, fn() {
                let l_sx = jr.as_i(jr.call_static("Math", "floorMod_2", [jr.add(jr.sub(jr.get(l_col), l_x), l_offset_x), l_tile_width]))
                let l_columns = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(l_tile_width, l_sx), jr.sub(l_right, jr.get(l_col))]))
                case jr.truth(jr.get_field(this, "suppliedFrame")) {
                    True -> {
                    jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "original"), jr.add(jr.mul(l_sy, l_tile_width), l_sx), l_tile_width, jr.get(l_col), jr.get(l_row), l_columns, l_rows, jr.JBool(True)])
                    Nil
                }
                    False -> {
                    jr.call(l_graphics, "drawRegion_9", [l_tile, l_sx, l_sy, l_columns, l_rows, jr.JInt(0), jr.get(l_col), jr.get(l_row), jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
                    Nil
                }
                }
                jr.compound(fn() { jr.get(l_col) }, fn(jv) { jr.add(jv, l_columns) }, fn(jv) { jr.set(l_col, jv) })
                Nil
            })
                Nil
            }
            jr.compound(fn() { jr.get(l_row) }, fn(jv) { jr.add(jv, l_rows) }, fn(jv) { jr.set(l_row, jv) })
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m32__region(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_mask_x, l_mask_y, l_mask_width, l_mask_height] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_mask_x = jr.as_i(l_mask_x)
    let l_mask_y = jr.as_i(l_mask_y)
    let l_mask_width = jr.as_i(l_mask_width)
    let l_mask_height = jr.as_i(l_mask_height)
        let l_left = jr.as_i(jr.call_static("Math", "max_2", [l_x, l_mask_x]))
        let l_top = jr.as_i(jr.call_static("Math", "max_2", [l_y, l_mask_y]))
        let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_x, jr.get_field(this, "width")), jr.add(l_mask_x, l_mask_width)]))
        let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_y, jr.get_field(this, "height")), jr.add(l_mask_y, l_mask_height)]))
        case jr.truth(case jr.truth(jr.lt(l_left, l_right)) { True -> jr.lt(l_top, l_bottom) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "drawRegion_9", [jr.get_field(this, "source"), jr.sub(l_left, l_x), jr.sub(l_top, l_y), jr.sub(l_right, l_left), jr.sub(l_bottom, l_top), jr.JInt(0), l_left, l_top, jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m34__tint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_pixel, l_tint] = jargs
    let l_pixel = jr.as_i(l_pixel)
    let l_tint = jr.as_i(l_tint)
    jr.method(fn() {
            case jr.truth(jr.eq(l_tint, jr.JInt(jr.wrap_i(0xffffffff)))) {
            True -> {
            jr.ret(jr.as_i(l_pixel))
            Nil
        }
            False -> Nil
        }
            let l_alpha = jr.as_i(jr.div(jr.mul(jr.ushr(l_pixel, jr.JInt(24)), jr.ushr(l_tint, jr.JInt(24))), jr.JInt(255)))
            let l_red = jr.as_i(jr.div(jr.mul(jr.band(jr.shr(l_pixel, jr.JInt(16)), jr.JInt(255)), jr.band(jr.shr(l_tint, jr.JInt(16)), jr.JInt(255))), jr.JInt(255)))
            let l_green = jr.as_i(jr.div(jr.mul(jr.band(jr.shr(l_pixel, jr.JInt(8)), jr.JInt(255)), jr.band(jr.shr(l_tint, jr.JInt(8)), jr.JInt(255))), jr.JInt(255)))
            let l_blue = jr.as_i(jr.div(jr.mul(jr.band(l_pixel, jr.JInt(255)), jr.band(l_tint, jr.JInt(255))), jr.JInt(255)))
            jr.ret(jr.as_i(jr.bor(jr.bor(jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.shl(l_red, jr.JInt(16))), jr.shl(l_green, jr.JInt(8))), l_blue)))
        jr.JNull
    })
}

fn c1_m35__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_angle, l_w, l_h] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_angle = jr.as_i(l_angle)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
        jr.call(this, "draw_7", [l_graphics, l_x, l_y, l_angle, l_w, l_h, jr.JInt(jr.wrap_i(0xffffffff))])
    jr.JNull
}

fn c1_m36__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_angle, l_w, l_h, l_tint] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_angle = jr.as_i(l_angle)
    let l_w = jr.as_i(l_w)
    let l_h = jr.as_i(l_h)
    let l_tint = jr.as_i(l_tint)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_w, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.le(l_h, jr.JInt(0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_heading = jr.as_i(jr.call_static("Math", "floorMod_2", [l_angle, jr.JInt(360)]))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.get_field(this, "suppliedFrame")) { True -> jr.eq(l_heading, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(l_w, jr.get_field(this, "width")) False -> jr.JBool(False) }) { True -> jr.eq(l_h, jr.get_field(this, "height")) False -> jr.JBool(False) }) { True -> jr.eq(l_tint, jr.JInt(jr.wrap_i(0xffffffff))) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "original"), jr.JInt(0), l_w, l_x, l_y, l_w, l_h, jr.JBool(True)])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.get_field(this, "suppliedFrame"))) { True -> case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_tint, jr.JInt(jr.wrap_i(0xffffffff)))) { True -> jr.eq(l_heading, jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.eq(l_w, jr.get_field(this, "width")) False -> jr.JBool(False) }) { True -> jr.eq(l_h, jr.get_field(this, "height")) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> jr.gt(jr.mul(jr.to_j(l_w), jr.to_j(l_h)), jr.JLong(1048576)) } False -> jr.JBool(False) }) {
            True -> {
            let l_left = jr.as_i(jr.call_static("Math", "max_2", [l_x, jr.call(l_graphics, "getClipX_0", [])]))
            let l_top = jr.as_i(jr.call_static("Math", "max_2", [l_y, jr.call(l_graphics, "getClipY_0", [])]))
            let l_right = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_x, jr.get_field(this, "width")), jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", []))]))
            let l_bottom = jr.as_i(jr.call_static("Math", "min_2", [jr.add(l_y, jr.get_field(this, "height")), jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", []))]))
            case jr.truth(case jr.truth(jr.lt(l_left, l_right)) { True -> jr.lt(l_top, l_bottom) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_graphics, "drawRegion_9", [jr.get_field(this, "source"), jr.sub(l_left, l_x), jr.sub(l_top, l_y), jr.sub(l_right, l_left), jr.sub(l_bottom, l_top), jr.JInt(0), l_left, l_top, jr.bor(jr.get_static("Graphics", "LEFT"), jr.get_static("Graphics", "TOP"))])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_columns = jr.as_i(case jr.truth(jr.eq(l_heading, jr.JInt(0))) { True -> l_w False -> jr.to_i(jr.call_static("Math", "ceil_1", [jr.call_static("Math", "hypot_2", [l_w, l_h])])) })
            let l_rows = jr.as_i(case jr.truth(jr.eq(l_heading, jr.JInt(0))) { True -> l_h False -> l_columns })
            let l_draw_x = jr.as_i(jr.add(l_x, jr.div(jr.sub(l_w, l_columns), jr.JInt(2))))
            let l_draw_y = jr.as_i(jr.add(l_y, jr.div(jr.sub(l_h, l_rows), jr.JInt(2))))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.le(jr.add(l_draw_x, l_columns), jr.call(l_graphics, "getClipX_0", []))) { True -> jr.JBool(True) False -> jr.le(jr.add(l_draw_y, l_rows), jr.call(l_graphics, "getClipY_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(l_draw_x, jr.add(jr.call(l_graphics, "getClipX_0", []), jr.call(l_graphics, "getClipWidth_0", []))) }) { True -> jr.JBool(True) False -> jr.ge(l_draw_y, jr.add(jr.call(l_graphics, "getClipY_0", []), jr.call(l_graphics, "getClipHeight_0", []))) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.eq(jr.alen(jr.get_field(this, "original")), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "original", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
            jr.call(jr.get_field(this, "source"), "getRGB_7", [jr.get_field(this, "original"), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height")])
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.alen(jr.get_field(this, "rotated")), jr.mul(l_columns, l_rows))) {
            True -> {
            jr.set_field(this, "rotated", jr.new_array("I", 1, [jr.mul(l_columns, l_rows)]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "lastAngle"), l_heading)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "lastWidth"), l_w) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "lastHeight"), l_h) }) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "lastTint"), l_tint) }) {
            True -> {
            let l_cos = jr.as_d(jr.call_static("Math", "cos_1", [jr.call_static("Math", "toRadians_1", [l_heading])]))
            let l_sin = jr.as_d(jr.call_static("Math", "sin_1", [jr.call_static("Math", "toRadians_1", [l_heading])]))
            {
                let l_row = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                let l_dy = jr.as_d(jr.sub(jr.add(jr.to_d(jr.get(l_row)), jr.JDouble(0.5)), jr.mul(jr.to_d(l_rows), jr.JDouble(0.5))))
                {
                    let l_col = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_col), l_columns) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                    let l_dx = jr.as_d(jr.sub(jr.add(jr.to_d(jr.get(l_col)), jr.JDouble(0.5)), jr.mul(jr.to_d(l_columns), jr.JDouble(0.5))))
                    let l_sx = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.add(jr.mul(jr.to_d(jr.get_field(this, "width")), jr.JDouble(0.5)), jr.div(jr.mul(jr.add(jr.mul(l_cos, l_dx), jr.mul(l_sin, l_dy)), jr.to_d(jr.get_field(this, "width"))), jr.to_d(l_w)))])))
                    let l_sy = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.add(jr.mul(jr.to_d(jr.get_field(this, "height")), jr.JDouble(0.5)), jr.div(jr.mul(jr.add(jr.mul(jr.neg(l_sin), l_dx), jr.mul(l_cos, l_dy)), jr.to_d(jr.get_field(this, "height"))), jr.to_d(l_h)))])))
                    jr.aset(jr.get_field(this, "rotated"), jr.add(jr.mul(jr.get(l_row), l_columns), jr.get(l_col)), jr.as_i(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_sx, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_sy, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_sx, jr.get_field(this, "width")) }) { True -> jr.JBool(True) False -> jr.ge(l_sy, jr.get_field(this, "height")) }) { True -> jr.JInt(0) False -> jr.call_static("GDWorldImage", "tint_2", [jr.aget(jr.get_field(this, "original"), jr.add(jr.mul(l_sy, jr.get_field(this, "width")), l_sx)), l_tint]) }))
                    Nil
                })
                    Nil
                }
                Nil
            })
                Nil
            }
            jr.set_field(this, "lastWidth", jr.as_i(l_w))
            jr.set_field(this, "lastHeight", jr.as_i(l_h))
            jr.set_field(this, "lastAngle", jr.as_i(l_heading))
            jr.set_field(this, "lastTint", jr.as_i(l_tint))
            Nil
        }
            False -> Nil
        }
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "rotated"), jr.JInt(0), l_columns, l_draw_x, l_draw_y, l_columns, l_rows, jr.JBool(True)])
        jr.JNull
    })
}

fn c1_jinit15(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "source", jr.call_static("GDWorldImage", "load_1", [l_resource]))
        jr.set_field(this, "width", jr.as_i(jr.call(jr.get_field(this, "source"), "getWidth_0", [])))
        jr.set_field(this, "height", jr.as_i(jr.call(jr.get_field(this, "source"), "getHeight_0", [])))
    this
}

fn c1_jinit17(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "source", l_image)
        jr.set_field(this, "width", jr.as_i(jr.call(l_image, "getWidth_0", [])))
        jr.set_field(this, "height", jr.as_i(jr.call(l_image, "getHeight_0", [])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDWorldImage",
        "org.allbinary.game.layer.GDWorldImage",
        "Object",
        [],
        False,
        [#("source", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("original", jr.JNull), #("suppliedFrame", jr.JBool(False)), #("rotated", jr.JNull), #("lastWidth", jr.JInt(0)), #("lastHeight", jr.JInt(0)), #("lastAngle", jr.JInt(0)), #("panelPixels", jr.JNull), #("panelWidth", jr.JInt(0)), #("panelHeight", jr.JInt(0)), #("panelBorders", jr.JNull), #("tiledPanel", jr.JBool(False)), #("lastAlpha", jr.JInt(0)), #("translucent", jr.JNull), #("repeated", jr.JNull), #("lastTint", jr.JInt(0))],
        [#("loader", jr.JNull)],
        [
            jr.Method("setFrame_1", ["intArr"], False, c1_m6__setframe), 
            jr.Method("install_1", ["GDWorldImage$Source"], True, c1_m13__install), 
            jr.Method("load_1", ["String"], True, c1_m14__load), 
            jr.Method("getSource_0", [], False, c1_m16__getsource), 
            jr.Method("filter_3", ["String", "int", "int"], False, c1_m18__filter), 
            jr.Method("panelCoordinate_6", ["int", "int", "int", "int", "int", "boolean"], True, c1_m19__panelcoordinate), 
            jr.Method("panel_7", ["Graphics", "int", "int", "int", "int", "intArr", "boolean"], False, c1_m25__panel), 
            jr.Method("tileImage_1", ["int"], False, c1_m28__tileimage), 
            jr.Method("repeatedTile_0", [], False, c1_m30__repeatedtile), 
            jr.Method("tile_8", ["Graphics", "int", "int", "int", "int", "int", "int", "int"], False, c1_m31__tile), 
            jr.Method("region_7", ["Graphics", "int", "int", "int", "int", "int", "int"], False, c1_m32__region), 
            jr.Method("tint_2", ["int", "int"], True, c1_m34__tint), 
            jr.Method("draw_6", ["Graphics", "int", "int", "int", "int", "int"], False, c1_m35__draw), 
            jr.Method("draw_7", ["Graphics", "int", "int", "int", "int", "int", "int"], False, c1_m36__draw), 
            jr.Method("jinit_1", ["String"], False, c1_jinit15), 
            jr.Method("jinit_1", ["MidpImage"], False, c1_jinit17)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDWorldImage$Source

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource] = jargs
    jr.call_static("MidpImage", "createImage_1", [jr.concat(jr.JStr("/"), l_resource)])
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDWorldImage$Source",
        "org.allbinary.game.layer.GDWorldImage$Source",
        "Object",
        [],
        False,
        [],
        [],
        [
            jr.Method("load_1", ["String"], False, c2_m1__load), 
            jr.Method("jinit_0", [], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

