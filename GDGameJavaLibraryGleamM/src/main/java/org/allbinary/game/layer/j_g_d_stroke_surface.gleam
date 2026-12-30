// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDStrokeSurface

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "color", jr.as_i(jr.JInt(jr.wrap_i(0xff000000))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDStrokeSurface", "EMPTY", jr.new("GDStrokeSurface", [jr.JInt(0), jr.JInt(0)]))
    jr.JNull
}

fn c1_m11__width(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(this, "right"), jr.get_field(this, "left"))]))
}

fn c1_m12__height(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(this, "bottom"), jr.get_field(this, "top"))]))
}

fn c1_m13__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "left"))
}

fn c1_m14__top(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "top"))
}

fn c1_m15__setcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rgb] = jargs
    let l_rgb = jr.as_i(l_rgb)
        case jr.truth(jr.ne(this, jr.get_static("GDStrokeSurface", "EMPTY"))) {
            True -> {
            jr.set_field(this, "color", jr.as_i(jr.bor(jr.JInt(jr.wrap_i(0xff000000)), l_rgb)))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m16__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(this, "width_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_y = jr.cell(jr.as_i(jr.get_field(this, "top")))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.get_field(this, "bottom")) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            jr.call_static("Arrays", "fill_4", [jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "stride")), jr.get_field(this, "left")), jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "stride")), jr.get_field(this, "right")), jr.JInt(0)])
            Nil
        })
            Nil
        }
            jr.set_field(this, "left", jr.as_i(jr.get_field(this, "stride")))
            jr.set_field(this, "right", jr.as_i(jr.JInt(0)))
            jr.set_field(this, "top", jr.as_i(jr.get_field(this, "rows")))
            jr.set_field(this, "bottom", jr.as_i(jr.JInt(0)))
        jr.JNull
    })
}

fn c1_m17__stroke(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x1, l_y1, l_x2, l_y2, l_diameter] = jargs
    let l_x1 = jr.as_d(l_x1)
    let l_y1 = jr.as_d(l_y1)
    let l_x2 = jr.as_d(l_x2)
    let l_y2 = jr.as_d(l_y2)
    let l_diameter = jr.as_d(l_diameter)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_diameter, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.eq(this, jr.get_static("GDStrokeSurface", "EMPTY")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_radius = jr.as_d(jr.call_static("Math", "max_2", [jr.JDouble(0.5), jr.div(l_diameter, jr.JDouble(2.0))]))
            let l_min_x = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "floor_1", [jr.sub(jr.call_static("Math", "min_2", [l_x1, l_x2]), l_radius)]))]))
            let l_min_y = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "floor_1", [jr.sub(jr.call_static("Math", "min_2", [l_y1, l_y2]), l_radius)]))]))
            let l_max_x = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "stride"), jr.JInt(1)), jr.to_i(jr.call_static("Math", "ceil_1", [jr.add(jr.call_static("Math", "max_2", [l_x1, l_x2]), l_radius)]))]))
            let l_max_y = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.get_field(this, "rows"), jr.JInt(1)), jr.to_i(jr.call_static("Math", "ceil_1", [jr.add(jr.call_static("Math", "max_2", [l_y1, l_y2]), l_radius)]))]))
            let l_dx = jr.as_d(jr.sub(l_x2, l_x1))
            let l_dy = jr.as_d(jr.sub(l_y2, l_y1))
            let l_squared = jr.as_d(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))
            {
            let l_y = jr.cell(jr.as_i(l_min_y))
            jr.for_simple(fn() { jr.le(jr.get(l_y), l_max_y) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            {
                let l_x = jr.cell(jr.as_i(l_min_x))
                jr.for_simple(fn() { jr.le(jr.get(l_x), l_max_x) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_t = jr.as_d(case jr.truth(jr.eq(l_squared, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.add(jr.mul(jr.sub(jr.to_d(jr.get(l_x)), l_x1), l_dx), jr.mul(jr.sub(jr.to_d(jr.get(l_y)), l_y1), l_dy)), l_squared)])]) })
                let l_rx = jr.as_d(jr.sub(jr.sub(jr.to_d(jr.get(l_x)), l_x1), jr.mul(l_t, l_dx)))
                let l_ry = jr.as_d(jr.sub(jr.sub(jr.to_d(jr.get(l_y)), l_y1), jr.mul(l_t, l_dy)))
                case jr.truth(jr.le(jr.add(jr.mul(l_rx, l_rx), jr.mul(l_ry, l_ry)), jr.mul(l_radius, l_radius))) {
                    True -> {
                    jr.aset(jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get(l_y), jr.get_field(this, "stride")), jr.get(l_x)), jr.as_i(jr.get_field(this, "color")))
                    jr.set_field(this, "left", jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "left"), jr.get(l_x)])))
                    jr.set_field(this, "top", jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "top"), jr.get(l_y)])))
                    jr.set_field(this, "right", jr.as_i(jr.call_static("Math", "max_2", [jr.get_field(this, "right"), jr.add(jr.get(l_x), jr.JInt(1))])))
                    jr.set_field(this, "bottom", jr.as_i(jr.call_static("Math", "max_2", [jr.get_field(this, "bottom"), jr.add(jr.get(l_y), jr.JInt(1))])))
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
    })
}

fn c1_m18__pixel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_x, jr.get_field(this, "left"))) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.get_field(this, "right")) }) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.get_field(this, "top")) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.get_field(this, "bottom")) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.aget(jr.get_field(this, "pixels"), jr.add(jr.mul(l_y, jr.get_field(this, "stride")), l_x))))
        jr.JNull
    })
}

fn c1_m19__snapshot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            case jr.truth(jr.eq(jr.call(this, "width_0", []), jr.JInt(0))) {
            True -> {
            jr.ret(jr.get_static("GDStrokeSurface", "EMPTY"))
            Nil
        }
            False -> Nil
        }
            let l_image = jr.new("GDStrokeSurface", [jr.call(this, "width_0", []), jr.call(this, "height_0", [])])
            jr.set_field(l_image, "left", jr.JInt(0))
            jr.set_field(l_image, "top", jr.JInt(0))
            jr.set_field(l_image, "right", jr.get_field(l_image, "stride"))
            jr.set_field(l_image, "bottom", jr.get_field(l_image, "rows"))
            {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), jr.get_field(l_image, "rows")) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            jr.call_static("System", "arraycopy_5", [jr.get_field(this, "pixels"), jr.add(jr.mul(jr.add(jr.get(l_row), jr.get_field(this, "top")), jr.get_field(this, "stride")), jr.get_field(this, "left")), jr.get_field(l_image, "pixels"), jr.mul(jr.get(l_row), jr.get_field(l_image, "stride")), jr.get_field(l_image, "stride")])
            Nil
        })
            Nil
        }
            jr.ret(l_image)
        jr.JNull
    })
}

fn c1_m20__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(case jr.truth(jr.gt(jr.call(this, "width_0", []), jr.JInt(0))) { True -> jr.gt(jr.call(this, "height_0", []), jr.JInt(0)) False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.add(jr.mul(jr.get_field(this, "top"), jr.get_field(this, "stride")), jr.get_field(this, "left")), jr.get_field(this, "stride"), jr.add(l_x, jr.get_field(this, "left")), jr.add(l_y, jr.get_field(this, "top")), jr.call(this, "width_0", []), jr.call(this, "height_0", []), jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "stride", jr.as_i(l_width))
        jr.set_field(this, "rows", jr.as_i(l_height))
        jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(l_width, l_height)]))
        jr.set_field(this, "left", jr.as_i(l_width))
        jr.set_field(this, "top", jr.as_i(l_height))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDStrokeSurface",
        "org.allbinary.game.layer.GDStrokeSurface",
        "Object",
        [],
        False,
        [#("stride", jr.JInt(0)), #("rows", jr.JInt(0)), #("pixels", jr.JNull), #("left", jr.JInt(0)), #("top", jr.JInt(0)), #("right", jr.JInt(0)), #("bottom", jr.JInt(0)), #("color", jr.JInt(0))],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("width_0", [], False, c1_m11__width), 
            jr.Method("height_0", [], False, c1_m12__height), 
            jr.Method("left_0", [], False, c1_m13__left), 
            jr.Method("top_0", [], False, c1_m14__top), 
            jr.Method("setColor_1", ["int"], False, c1_m15__setcolor), 
            jr.Method("clear_0", [], False, c1_m16__clear), 
            jr.Method("stroke_5", ["double", "double", "double", "double", "double"], False, c1_m17__stroke), 
            jr.Method("pixel_2", ["int", "int"], False, c1_m18__pixel), 
            jr.Method("snapshot_0", [], False, c1_m19__snapshot), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m20__paint), 
            jr.Method("jinit_2", ["int", "int"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

