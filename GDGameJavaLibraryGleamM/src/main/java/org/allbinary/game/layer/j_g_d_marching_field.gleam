// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDMarchingField

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "threshold", jr.as_d(jr.JDouble(1.0)))
    jr.set_field(this, "territoryBorder", jr.as_d(jr.JDouble(19.0)))
    jr.set_field(this, "runs", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "floodQueue", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDMarchingField", "EMPTY", jr.new("GDMarchingField", [jr.JInt(0), jr.JInt(0), jr.JInt(1), jr.JInt(1)]))
    jr.JNull
}

fn c1_m19__setfill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_red, l_green, l_blue, l_alpha] = jargs
    let l_red = jr.as_i(l_red)
    let l_green = jr.as_i(l_green)
    let l_blue = jr.as_i(l_blue)
    let l_alpha = jr.as_i(l_alpha)
        jr.set_field(this, "fill", jr.as_i(jr.bor(jr.bor(jr.bor(jr.shl(l_alpha, jr.JInt(24)), jr.shl(l_red, jr.JInt(16))), jr.shl(l_green, jr.JInt(8))), l_blue)))
        jr.set_field(this, "pixels", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "width"), jr.get_field(this, "height"))]))
        jr.set_field(this, "dirty", jr.JBool(True))
    jr.JNull
}

fn c1_m20__fillopacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.ushr(jr.get_field(this, "fill"), jr.JInt(24)))
}

fn c1_m21__setfillcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_color] = jargs
    let l_color = jr.as_i(l_color)
        let l_next = jr.as_i(jr.bor(jr.band(jr.get_field(this, "fill"), jr.JInt(jr.wrap_i(0xff000000))), jr.band(l_color, jr.JInt(jr.wrap_i(0xffffff)))))
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "fill"), l_next)) { True -> jr.ne(this, jr.get_static("GDMarchingField", "EMPTY")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "fill", jr.as_i(l_next))
            jr.set_field(this, "dirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m22__setfillopacity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_opacity] = jargs
    let l_opacity = jr.as_i(l_opacity)
        let l_next = jr.as_i(jr.bor(jr.band(jr.get_field(this, "fill"), jr.JInt(jr.wrap_i(0xffffff))), jr.shl(jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(255), l_opacity])]), jr.JInt(24))))
        case jr.truth(case jr.truth(jr.ne(jr.get_field(this, "fill"), l_next)) { True -> jr.ne(this, jr.get_static("GDMarchingField", "EMPTY")) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "fill", jr.as_i(l_next))
            jr.set_field(this, "dirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m23__threshold(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "threshold"))
}

fn c1_m24__cellwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "cellWidth"))
}

fn c1_m25__cellheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_d(jr.get_field(this, "cellHeight"))
}

fn c1_m26__filloutside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "outside")
}

fn c1_m27__setinterpolated(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
        jr.set_field(this, "interpolated", l_value)
    jr.JNull
}

fn c1_m28__setthreshold(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_threshold] = jargs
    let l_threshold = jr.as_d(l_threshold)
        case jr.truth(case jr.truth(jr.ne(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.ne(jr.get_field(this, "threshold"), l_threshold) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "threshold", jr.as_d(l_threshold))
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m29__setfilloutside(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
        case jr.truth(case jr.truth(jr.ne(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.ne(jr.get_field(this, "outside"), l_value) False -> jr.JBool(False) }) {
            True -> {
            jr.set_field(this, "outside", l_value)
            jr.set_field(this, "dirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m30__setcellsize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height] = jargs
    let l_width = jr.as_d(l_width)
    let l_height = jr.as_d(l_height)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.JBool(True) False -> jr.lt(l_width, jr.JDouble(1.0)) }) { True -> jr.JBool(True) False -> jr.lt(l_height, jr.JDouble(1.0)) }) { True -> jr.JBool(True) False -> jr.call_static("Double", "isNaN_1", [l_width]) }) { True -> jr.JBool(True) False -> jr.call_static("Double", "isNaN_1", [l_height]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ne(l_width, jr.get_field(this, "cellWidth"))) { True -> jr.JBool(True) False -> jr.ne(l_height, jr.get_field(this, "cellHeight")) }) {
            True -> {
            jr.set_field(this, "cellWidth", jr.as_d(l_width))
            jr.set_field(this, "cellHeight", jr.as_d(l_height))
            case jr.truth(jr.get_field(this, "interpolated")) {
                True -> {
                jr.call(this, "clear_0", [])
                Nil
            }
                False -> Nil
            }
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m31__valueat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            let l_column = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.div(l_x, jr.get_field(this, "cellWidth"))])))
            let l_row = jr.as_i(jr.to_i(jr.call_static("Math", "floor_1", [jr.div(l_y, jr.get_field(this, "cellHeight"))])))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_row, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_column, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_row, jr.alen(jr.get_field(this, "values"))) }) { True -> jr.JBool(True) False -> jr.ge(l_column, jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0)))) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.not(jr.get_field(this, "interpolated"))) {
            True -> {
            jr.ret(jr.as_d(jr.aget(jr.aget(jr.get_field(this, "values"), l_row), l_column)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.ge(jr.add(l_row, jr.JInt(1)), jr.call(this, "rows_0", []))) { True -> jr.JBool(True) False -> jr.ge(jr.add(l_column, jr.JInt(1)), jr.call(this, "columns_0", [])) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            let l_grid_x = jr.as_d(jr.div(l_x, jr.get_field(this, "cellWidth")))
            let l_grid_y = jr.as_d(jr.div(l_y, jr.get_field(this, "cellHeight")))
            let l_weighted = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_total = jr.cell(jr.as_d(jr.JDouble(0.0)))
            {
            let l_v = jr.cell(jr.as_i(l_row))
            jr.for_simple(fn() { jr.le(jr.get(l_v), jr.add(l_row, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_v) }, fn(jv) { jr.set(l_v, jv) }, 1, True) Nil }, fn() {
            {
                let l_u = jr.cell(jr.as_i(l_column))
                jr.for_simple(fn() { jr.le(jr.get(l_u), jr.add(l_column, jr.JInt(1))) }, fn() { jr.incr(fn() { jr.get(l_u) }, fn(jv) { jr.set(l_u, jv) }, 1, True) Nil }, fn() {
                let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(jr.to_d(jr.get(l_u)), l_grid_x), jr.sub(jr.to_d(jr.get(l_v)), l_grid_y)]))
                case jr.truth(jr.eq(l_distance, jr.JDouble(0.0))) {
                    True -> {
                    jr.ret(jr.as_d(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_v)), jr.get(l_u))))
                    Nil
                }
                    False -> Nil
                }
                jr.compound(fn() { jr.get(l_weighted) }, fn(jv) { jr.add(jv, jr.div(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_v)), jr.get(l_u)), l_distance)) }, fn(jv) { jr.set(l_weighted, jv) })
                jr.compound(fn() { jr.get(l_total) }, fn(jv) { jr.add(jv, jr.div(jr.JDouble(1.0), l_distance)) }, fn(jv) { jr.set(l_total, jv) })
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            jr.ret(jr.as_d(jr.div(jr.get(l_weighted), jr.get(l_total))))
        jr.JNull
    })
}

fn c1_m32__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_d(l_x)
    let l_y = jr.as_d(l_y)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.get_field(this, "interpolated")) { True -> jr.get_field(this, "outside") False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.lt(jr.call(this, "valueAt_2", [l_x, l_y]), jr.get_field(this, "threshold")))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.gt(jr.call(this, "valueAt_2", [l_x, l_y]), jr.get_field(this, "threshold")))
        jr.JNull
    })
}

fn c1_m33__initializeterritory(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_border] = jargs
    let l_border = jr.as_d(l_border)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.set_field(this, "territoryBorder", jr.as_d(l_border))
            jr.call(this, "clear_0", [])
            jr.call(this, "stroke_7", [jr.JInt(0), jr.JInt(0), jr.get_field(this, "width"), jr.JInt(0), l_border, jr.JDouble(1.5), jr.JBool(False)])
            jr.call(this, "stroke_7", [jr.get_field(this, "width"), jr.JInt(0), jr.get_field(this, "width"), jr.get_field(this, "height"), l_border, jr.JDouble(1.5), jr.JBool(False)])
            jr.call(this, "stroke_7", [jr.get_field(this, "width"), jr.get_field(this, "height"), jr.JInt(0), jr.get_field(this, "height"), l_border, jr.JDouble(1.5), jr.JBool(False)])
            jr.call(this, "stroke_7", [jr.JInt(0), jr.get_field(this, "height"), jr.JInt(0), jr.JInt(0), l_border, jr.JDouble(1.5), jr.JBool(False)])
            jr.call(this, "draw_0", [])
            jr.call(this, "updateHitboxes_0", [])
        jr.JNull
    })
}

fn c1_m34__completion(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_start = jr.as_d(jr.mul(jr.get_field(this, "territoryBorder"), jr.JDouble(1.5)))
        let l_stride_x = jr.as_d(jr.div(jr.sub(jr.to_d(jr.get_field(this, "width")), jr.mul(jr.JDouble(2.0), l_start)), jr.JDouble(9.0)))
        let l_stride_y = jr.as_d(jr.div(jr.sub(jr.to_d(jr.get_field(this, "height")), jr.mul(jr.JDouble(2.0), l_start)), jr.JDouble(9.0)))
        let l_count = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.JInt(10)) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_x), jr.JInt(10)) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                case jr.truth(jr.gt(jr.call(this, "valueAt_2", [jr.add(l_start, jr.mul(jr.to_d(jr.get(l_x)), l_stride_x)), jr.add(l_start, jr.mul(jr.to_d(jr.get(l_y)), l_stride_y))]), jr.JDouble(1.0))) {
                    True -> {
                    jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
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
    jr.as_i(jr.get(l_count))
}

fn c1_m36__visit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_threshold, l_fill_value, l_erase, l_count] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_threshold = jr.as_d(l_threshold)
    let l_fill_value = jr.as_d(l_fill_value)
    let l_count = jr.as_i(l_count)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_x, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.call(this, "columns_0", [])) }) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.call(this, "rows_0", [])) }) {
            True -> {
            jr.ret(jr.as_i(l_count))
            Nil
        }
            False -> Nil
        }
            let l_old = jr.as_d(jr.aget(jr.aget(jr.get_field(this, "values"), l_y), l_x))
            case jr.truth(case jr.truth(jr.eq(l_old, l_fill_value)) { True -> jr.JBool(True) False -> case jr.truth(l_erase) { True -> jr.le(l_old, l_threshold) False -> jr.ge(l_old, l_threshold) } }) {
            True -> {
            jr.ret(jr.as_i(l_count))
            Nil
        }
            False -> Nil
        }
            jr.aset(jr.aget(jr.get_field(this, "values"), l_y), l_x, l_fill_value)
            jr.aset(jr.get_field(this, "floodQueue"), l_count, jr.as_i(jr.add(jr.mul(l_y, jr.call(this, "columns_0", [])), l_x)))
            jr.ret(jr.as_i(jr.add(l_count, jr.JInt(1))))
        jr.JNull
    })
}

fn c1_m37__flood(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_origin_x, l_origin_y, l_limit, l_thickness, l_capping_ratio, l_erase] = jargs
    let l_origin_x = jr.as_d(l_origin_x)
    let l_origin_y = jr.as_d(l_origin_y)
    let l_limit = jr.as_d(l_limit)
    let l_thickness = jr.as_d(l_thickness)
    let l_capping_ratio = jr.as_d(l_capping_ratio)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_columns = jr.as_i(jr.call(this, "columns_0", []))
            let l_rows = jr.as_i(jr.call(this, "rows_0", []))
            case jr.truth(jr.lt(jr.alen(jr.get_field(this, "floodQueue")), jr.mul(l_rows, l_columns))) {
            True -> {
            jr.set_field(this, "floodQueue", jr.new_array("I", 1, [jr.mul(l_rows, l_columns)]))
            Nil
        }
            False -> Nil
        }
            let l_radius = jr.as_d(jr.div(l_thickness, jr.get_field(this, "cellWidth")))
            let l_fill_value = jr.as_d(case jr.truth(l_erase) { True -> jr.JInt(0) False -> jr.call_static("Math", "max_2", [l_limit, jr.mul(jr.mul(jr.mul(l_radius, l_radius), jr.JDouble(1024.0)), jr.JDouble(1024.0))]) })
            let l_count = jr.cell(jr.as_i(jr.call(this, "visit_6", [jr.to_i(jr.call_static("Math", "round_1", [jr.div(l_origin_x, jr.get_field(this, "cellWidth"))])), jr.to_i(jr.call_static("Math", "round_1", [jr.div(l_origin_y, jr.get_field(this, "cellHeight"))])), l_limit, l_fill_value, l_erase, jr.JInt(0)])))
            case jr.truth(jr.eq(jr.get(l_count), jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get(l_count)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_x = jr.as_i(jr.rem(jr.aget(jr.get_field(this, "floodQueue"), jr.get(l_i)), l_columns))
            let l_y = jr.as_i(jr.div(jr.aget(jr.get_field(this, "floodQueue"), jr.get(l_i)), l_columns))
            jr.set(l_count, jr.as_i(jr.call(this, "visit_6", [jr.sub(l_x, jr.JInt(1)), l_y, l_limit, l_fill_value, l_erase, jr.get(l_count)])))
            jr.set(l_count, jr.as_i(jr.call(this, "visit_6", [jr.add(l_x, jr.JInt(1)), l_y, l_limit, l_fill_value, l_erase, jr.get(l_count)])))
            jr.set(l_count, jr.as_i(jr.call(this, "visit_6", [l_x, jr.sub(l_y, jr.JInt(1)), l_limit, l_fill_value, l_erase, jr.get(l_count)])))
            jr.set(l_count, jr.as_i(jr.call(this, "visit_6", [l_x, jr.add(l_y, jr.JInt(1)), l_limit, l_fill_value, l_erase, jr.get(l_count)])))
            Nil
        })
            Nil
        }
            case jr.truth(case jr.truth(jr.gt(l_capping_ratio, jr.JDouble(0.0))) { True -> jr.gt(l_thickness, jr.JDouble(0.0)) False -> jr.JBool(False) }) {
            True -> {
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.get(l_count)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_x = jr.as_i(jr.rem(jr.aget(jr.get_field(this, "floodQueue"), jr.get(l_i)), l_columns))
                let l_y = jr.as_i(jr.div(jr.aget(jr.get_field(this, "floodQueue"), jr.get(l_i)), l_columns))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(l_x, jr.JInt(0))) { True -> jr.ne(jr.aget(jr.aget(jr.get_field(this, "values"), l_y), jr.sub(l_x, jr.JInt(1))), l_fill_value) False -> jr.JBool(False) }) { True -> jr.JBool(True) False -> case jr.truth(jr.lt(jr.add(l_x, jr.JInt(1)), l_columns)) { True -> jr.ne(jr.aget(jr.aget(jr.get_field(this, "values"), l_y), jr.add(l_x, jr.JInt(1))), l_fill_value) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> case jr.truth(jr.gt(l_y, jr.JInt(0))) { True -> jr.ne(jr.aget(jr.aget(jr.get_field(this, "values"), jr.sub(l_y, jr.JInt(1))), l_x), l_fill_value) False -> jr.JBool(False) } }) { True -> jr.JBool(True) False -> case jr.truth(jr.lt(jr.add(l_y, jr.JInt(1)), l_rows)) { True -> jr.ne(jr.aget(jr.aget(jr.get_field(this, "values"), jr.add(l_y, jr.JInt(1))), l_x), l_fill_value) False -> jr.JBool(False) } }) {
                    True -> {
                    jr.call(this, "stroke_7", [jr.mul(jr.to_d(l_x), jr.get_field(this, "cellWidth")), jr.mul(jr.to_d(l_y), jr.get_field(this, "cellHeight")), jr.mul(jr.to_d(l_x), jr.get_field(this, "cellWidth")), jr.mul(jr.to_d(l_y), jr.get_field(this, "cellHeight")), l_thickness, l_capping_ratio, l_erase])
                    jr.aset(jr.aget(jr.get_field(this, "values"), l_y), l_x, l_fill_value)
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
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m38__width(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "width"))
}

fn c1_m39__height(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.get_field(this, "height"))
}

fn c1_m40__columns(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))))
}

fn c1_m41__rows(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.as_i(jr.alen(jr.get_field(this, "values")))
}

fn c1_m42__setgridvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_column, l_row, l_value] = jargs
    let l_column = jr.as_i(l_column)
    let l_row = jr.as_i(l_row)
    let l_value = jr.as_d(l_value)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.JBool(True) False -> jr.lt(l_column, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.lt(l_row, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_column, jr.call(this, "columns_0", [])) }) { True -> jr.JBool(True) False -> jr.ge(l_row, jr.call(this, "rows_0", [])) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.ne(jr.aget(jr.aget(jr.get_field(this, "values"), l_row), l_column), l_value)) {
            True -> {
            jr.aset(jr.aget(jr.get_field(this, "values"), l_row), l_column, l_value)
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
            Nil
        }
            False -> Nil
        }
        jr.JNull
    })
}

fn c1_m43__transform(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_coefficient, l_offset] = jargs
    let l_coefficient = jr.as_d(l_coefficient)
    let l_offset = jr.as_d(l_offset)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.get_field(this, "values"), fn(l_row) { {
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_x), jr.alen(l_row)) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_row, jr.get(l_x), jr.as_d(case jr.truth(jr.eq(l_coefficient, jr.JDouble(0.0))) { True -> l_offset False -> jr.add(jr.mul(l_coefficient, jr.aget(l_row, jr.get(l_x))), l_offset) }))
                Nil
            })
                Nil
            }
            Nil
        } })
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m44__clamp(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_minimum, l_maximum] = jargs
    let l_minimum = jr.as_d(l_minimum)
    let l_maximum = jr.as_d(l_maximum)
    jr.method(fn() {
            case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.for_each_simple(jr.get_field(this, "values"), fn(l_row) { {
            {
                let l_x = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_x), jr.alen(l_row)) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_row, jr.get(l_x), jr.as_d(jr.call_static("Math", "max_2", [l_minimum, jr.call_static("Math", "min_2", [l_maximum, jr.aget(l_row, jr.get(l_x))])])))
                Nil
            })
                Nil
            }
            Nil
        } })
            jr.set_field(this, "dirty", jr.JBool(True))
            jr.set_field(this, "hitboxesDirty", jr.JBool(True))
        jr.JNull
    })
}

fn c1_m45__combine(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_old, l_value, l_operation] = jargs
    let l_old = jr.as_d(l_old)
    let l_value = jr.as_d(l_value)
    jr.method(fn() {
            {
        jr.switch(l_operation, [
        #(False, [jr.JStr("Addition")], fn() {
                jr.ret(jr.as_d(jr.add(l_old, l_value)))
            Nil
        }),
        #(False, [jr.JStr("Subtraction")], fn() {
                jr.ret(jr.as_d(jr.sub(l_old, l_value)))
            Nil
        }),
        #(False, [jr.JStr("Multiplication")], fn() {
                jr.ret(jr.as_d(jr.mul(l_old, l_value)))
            Nil
        }),
        #(False, [jr.JStr("Minimum")], fn() {
                jr.ret(jr.as_d(jr.call_static("Math", "min_2", [l_old, l_value])))
            Nil
        }),
        #(True, [], fn() {
                jr.ret(jr.as_d(jr.call_static("Math", "max_2", [l_old, l_value])))
            Nil
        })])
        Nil
        }
        jr.JNull
    })
}

fn c1_m46__hill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_center_x, l_center_y, l_height, l_radius, l_opacity, l_capping_ratio, l_operation] = jargs
    let l_center_x = jr.as_d(l_center_x)
    let l_center_y = jr.as_d(l_center_y)
    let l_height = jr.as_d(l_height)
    let l_radius = jr.as_d(l_radius)
    let l_opacity = jr.as_d(l_opacity)
    let l_capping_ratio = jr.as_d(l_capping_ratio)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.JBool(True) False -> jr.le(l_radius, jr.JDouble(0.0)) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_peak = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), l_height]))
            let l_scale = jr.as_d(jr.div(jr.mul(jr.mul(jr.call_static("Math", "log_1", [l_peak]), jr.get_field(this, "cellWidth")), jr.get_field(this, "cellWidth")), jr.mul(l_radius, l_radius)))
            let l_reach = jr.as_d(jr.mul(l_radius, l_capping_ratio))
            let l_first_x = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.sub(l_center_x, l_reach), jr.get_field(this, "cellWidth"))]))]))
            let l_last_x = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.call(this, "columns_0", []), jr.JInt(1)), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.add(l_center_x, l_reach), jr.get_field(this, "cellWidth"))]))]))
            let l_first_y = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.sub(l_center_y, l_reach), jr.get_field(this, "cellHeight"))]))]))
            let l_last_y = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.call(this, "rows_0", []), jr.JInt(1)), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.add(l_center_y, l_reach), jr.get_field(this, "cellHeight"))]))]))
            {
            let l_y = jr.cell(jr.as_i(l_first_y))
            jr.for_simple(fn() { jr.le(jr.get(l_y), l_last_y) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            let l_dy = jr.as_d(jr.sub(jr.to_d(jr.get(l_y)), jr.div(l_center_y, jr.get_field(this, "cellHeight"))))
            {
                let l_x = jr.cell(jr.as_i(l_first_x))
                jr.for_simple(fn() { jr.le(jr.get(l_x), l_last_x) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_dx = jr.as_d(jr.sub(jr.to_d(jr.get(l_x)), jr.div(l_center_x, jr.get_field(this, "cellWidth"))))
                let l_distance_squared = jr.as_d(jr.call_static("Math", "max_2", [jr.div(jr.JDouble(1.0), jr.to_d(jr.mul(jr.JInt(1024), jr.JInt(1024)))), jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy))]))
                let l_strength = jr.as_d(jr.mul(jr.mul(l_opacity, l_peak), jr.call_static("Math", "exp_1", [jr.mul(jr.neg(l_distance_squared), l_scale)])))
                jr.call(this, "setGridValue_3", [jr.get(l_x), jr.get(l_y), jr.call_static("GDMarchingField", "combine_3", [jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_y)), jr.get(l_x)), l_strength, l_operation])])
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

fn c1_m47__normal(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_point_x, l_point_y, l_component] = jargs
    let l_point_x = jr.as_d(l_point_x)
    let l_point_y = jr.as_d(l_point_y)
    let l_component = jr.as_i(l_component)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_point_x, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.lt(l_point_y, jr.JDouble(0.0)) }) { True -> jr.JBool(True) False -> jr.gt(l_point_x, jr.to_d(jr.get_field(this, "width"))) }) { True -> jr.JBool(True) False -> jr.gt(l_point_y, jr.to_d(jr.get_field(this, "height"))) }) {
            True -> {
            jr.ret(jr.as_d(jr.JDouble(0.0)))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.lt(jr.call(this, "rows_0", []), jr.JInt(3))) { True -> jr.JBool(True) False -> jr.lt(jr.call(this, "columns_0", []), jr.JInt(3)) }) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.eq(l_component, jr.JInt(2))) { True -> jr.JInt(1) False -> jr.JInt(0) })))
            Nil
        }
            False -> Nil
        }
            let l_grid_x = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "min_2", [jr.sub(jr.call(this, "columns_0", []), jr.JInt(2)), jr.div(l_point_x, jr.get_field(this, "cellWidth"))])]))
            let l_grid_y = jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), jr.call_static("Math", "min_2", [jr.sub(jr.call(this, "rows_0", []), jr.JInt(2)), jr.div(l_point_y, jr.get_field(this, "cellHeight"))])]))
            let l_column = jr.as_i(jr.to_i(l_grid_x))
            let l_row = jr.as_i(jr.to_i(l_grid_y))
            let l_nx = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_ny = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_nz = jr.cell(jr.as_d(jr.JDouble(0.0)))
            {
            let l_y = jr.cell(jr.as_i(l_row))
            jr.for_simple(fn() { jr.le(jr.to_d(jr.get(l_y)), jr.call_static("Math", "ceil_1", [l_grid_y])) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            {
                let l_x = jr.cell(jr.as_i(l_column))
                jr.for_simple(fn() { jr.le(jr.to_d(jr.get(l_x)), jr.call_static("Math", "ceil_1", [l_grid_x])) }, fn() { jr.incr(fn() { jr.get(l_x) }, fn(jv) { jr.set(l_x, jv) }, 1, True) Nil }, fn() {
                let l_z = jr.as_d(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_y)), jr.get(l_x)))
                let l_left = jr.as_d(jr.sub(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_y)), jr.sub(jr.get(l_x), jr.JInt(1))), l_z))
                let l_right = jr.as_d(jr.sub(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_y)), jr.add(jr.get(l_x), jr.JInt(1))), l_z))
                let l_top = jr.as_d(jr.sub(jr.aget(jr.aget(jr.get_field(this, "values"), jr.sub(jr.get(l_y), jr.JInt(1))), jr.get(l_x)), l_z))
                let l_bottom = jr.as_d(jr.sub(jr.aget(jr.aget(jr.get_field(this, "values"), jr.add(jr.get(l_y), jr.JInt(1))), jr.get(l_x)), l_z))
                let l_l = jr.as_d(jr.div(jr.JDouble(1.0), jr.call_static("Math", "hypot_2", [jr.JInt(1), l_left])))
                let l_r = jr.as_d(jr.div(jr.JDouble(1.0), jr.call_static("Math", "hypot_2", [jr.JInt(1), l_right])))
                let l_t = jr.as_d(jr.div(jr.JDouble(1.0), jr.call_static("Math", "hypot_2", [jr.JInt(1), l_top])))
                let l_b = jr.as_d(jr.div(jr.JDouble(1.0), jr.call_static("Math", "hypot_2", [jr.JInt(1), l_bottom])))
                let l_distance = jr.as_d(jr.call_static("Math", "hypot_2", [jr.sub(l_grid_x, jr.to_d(jr.get(l_x))), jr.sub(l_grid_y, jr.to_d(jr.get(l_y)))]))
                let l_weight = jr.as_d(case jr.truth(jr.eq(l_distance, jr.JDouble(0.0))) { True -> jr.JInt(1) False -> jr.div(jr.JDouble(1.0), l_distance) })
                jr.compound(fn() { jr.get(l_nx) }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.sub(jr.mul(l_left, l_l), jr.mul(l_right, l_r)), jr.add(l_t, l_b)), l_weight)) }, fn(jv) { jr.set(l_nx, jv) })
                jr.compound(fn() { jr.get(l_ny) }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.sub(jr.mul(l_top, l_t), jr.mul(l_bottom, l_b)), jr.add(l_l, l_r)), l_weight)) }, fn(jv) { jr.set(l_ny, jv) })
                jr.compound(fn() { jr.get(l_nz) }, fn(jv) { jr.add(jv, jr.mul(jr.mul(jr.add(l_l, l_r), jr.add(l_t, l_b)), l_weight)) }, fn(jv) { jr.set(l_nz, jv) })
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
            let l_length = jr.as_d(jr.call_static("Math", "sqrt_1", [jr.add(jr.add(jr.mul(jr.get(l_nx), jr.get(l_nx)), jr.mul(jr.get(l_ny), jr.get(l_ny))), jr.mul(jr.get(l_nz), jr.get(l_nz)))]))
            case jr.truth(jr.eq(l_length, jr.JDouble(0.0))) {
            True -> {
            jr.ret(jr.as_d(jr.to_d(case jr.truth(jr.eq(l_component, jr.JInt(2))) { True -> jr.JInt(1) False -> jr.JInt(0) })))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_d(jr.div(case jr.truth(jr.eq(l_component, jr.JInt(0))) { True -> jr.get(l_nx) False -> case jr.truth(jr.eq(l_component, jr.JInt(1))) { True -> jr.get(l_ny) False -> jr.get(l_nz) } }, l_length)))
        jr.JNull
    })
}

fn c1_m48__merge(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_operation] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(this, jr.get_static("GDMarchingField", "EMPTY"))) { True -> jr.JBool(True) False -> jr.eq(l_source, jr.get_static("GDMarchingField", "EMPTY")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_rows = jr.as_i(jr.call_static("Math", "min_2", [jr.alen(jr.get_field(this, "values")), jr.alen(jr.get_field(l_source, "values"))]))
            let l_columns = jr.as_i(jr.call_static("Math", "min_2", [jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))), jr.alen(jr.aget(jr.get_field(l_source, "values"), jr.JInt(0)))]))
            {
            let l_row = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_row), l_rows) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            let l_output = jr.aget(jr.get_field(this, "values"), jr.get(l_row))
            let l_input = jr.aget(jr.get_field(l_source, "values"), jr.get(l_row))
            {
                let l_column = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_column), l_columns) }, fn() { jr.incr(fn() { jr.get(l_column) }, fn(jv) { jr.set(l_column, jv) }, 1, True) Nil }, fn() {
                let l_old = jr.as_d(jr.aget(l_output, jr.get(l_column)))
                let l_value = jr.as_d(jr.aget(l_input, jr.get(l_column)))
                jr.aset(l_output, jr.get(l_column), jr.as_d(jr.call_static("GDMarchingField", "combine_3", [l_old, l_value, l_operation])))
                case jr.truth(jr.ne(jr.aget(l_output, jr.get(l_column)), l_old)) {
                    True -> {
                    jr.set_field(this, "dirty", jr.JBool(True))
                    jr.set_field(this, "hitboxesDirty", jr.JBool(True))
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

fn c1_m49__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_columns = jr.as_i(jr.add(jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.to_d(jr.get_field(this, "width")), jr.get_field(this, "cellWidth"))]))))
        let l_rows = jr.as_i(jr.add(jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.to_d(jr.get_field(this, "height")), jr.get_field(this, "cellHeight"))]))))
        case jr.truth(case jr.truth(jr.ne(jr.alen(jr.get_field(this, "values")), l_rows)) { True -> jr.JBool(True) False -> jr.ne(jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))), l_columns) }) {
            True -> {
            jr.set_field(this, "values", jr.new_array("D", 2, [l_rows, l_columns]))
            Nil
        }
            False -> {
            jr.for_each_simple(jr.get_field(this, "values"), fn(l_row) { {
                jr.call_static("Arrays", "fill_2", [l_row, jr.JDouble(0.0)])
                Nil
            } })
            Nil
        }
        }
        jr.set_field(this, "dirty", jr.JBool(True))
        jr.set_field(this, "hitboxesDirty", jr.JBool(True))
    jr.JNull
}

fn c1_m51__stroke(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_x, l_start_y, l_end_x, l_end_y, l_radius, l_cap, l_erase] = jargs
    let l_start_x = jr.as_d(l_start_x)
    let l_start_y = jr.as_d(l_start_y)
    let l_end_x = jr.as_d(l_end_x)
    let l_end_y = jr.as_d(l_end_y)
    let l_radius = jr.as_d(l_radius)
    let l_cap = jr.as_d(l_cap)
        jr.call(this, "stroke_8", [l_start_x, l_start_y, l_end_x, l_end_y, l_radius, l_cap, l_erase, jr.JBool(False)])
    jr.JNull
}

fn c1_m52__stroke(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_start_x, l_start_y, l_end_x, l_end_y, l_radius, l_cap, l_erase, l_additive] = jargs
    let l_start_x = jr.as_d(l_start_x)
    let l_start_y = jr.as_d(l_start_y)
    let l_end_x = jr.as_d(l_end_x)
    let l_end_y = jr.as_d(l_end_y)
    let l_radius = jr.as_d(l_radius)
    let l_cap = jr.as_d(l_cap)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.le(l_radius, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.eq(this, jr.get_static("GDMarchingField", "EMPTY")) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_dx = jr.as_d(jr.sub(l_end_x, l_start_x))
            let l_dy = jr.as_d(jr.sub(l_end_y, l_start_y))
            let l_length2 = jr.as_d(jr.add(jr.mul(l_dx, l_dx), jr.mul(l_dy, l_dy)))
            let l_r2 = jr.as_d(jr.mul(l_radius, l_radius))
            let l_reach = jr.as_d(case jr.truth(jr.le(l_cap, jr.JDouble(0.0))) { True -> jr.get_static("Double", "POSITIVE_INFINITY") False -> jr.mul(l_cap, l_radius) })
            let l_first_x = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.sub(jr.call_static("Math", "min_2", [l_start_x, l_end_x]), l_reach), jr.get_field(this, "cellWidth"))]))]))
            let l_last_x = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))), jr.JInt(1)), jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.add(jr.call_static("Math", "max_2", [l_start_x, l_end_x]), l_reach), jr.get_field(this, "cellWidth"))]))]))
            let l_first_y = jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.sub(jr.call_static("Math", "min_2", [l_start_y, l_end_y]), l_reach), jr.get_field(this, "cellHeight"))]))]))
            let l_last_y = jr.as_i(jr.call_static("Math", "min_2", [jr.sub(jr.alen(jr.get_field(this, "values")), jr.JInt(1)), jr.to_i(jr.call_static("Math", "floor_1", [jr.div(jr.add(jr.call_static("Math", "max_2", [l_start_y, l_end_y]), l_reach), jr.get_field(this, "cellHeight"))]))]))
            {
            let l_row = jr.cell(jr.as_i(l_first_y))
            jr.for_simple(fn() { jr.le(jr.get(l_row), l_last_y) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
            let l_y = jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get(l_row)), jr.get_field(this, "cellHeight")), l_start_y))
            {
                let l_col = jr.cell(jr.as_i(l_first_x))
                jr.for_loop("", fn() { jr.le(jr.get(l_col), l_last_x) }, fn() { jr.incr(fn() { jr.get(l_col) }, fn(jv) { jr.set(l_col, jv) }, 1, True) Nil }, fn() {
                let l_x = jr.as_d(jr.sub(jr.mul(jr.to_d(jr.get(l_col)), jr.get_field(this, "cellWidth")), l_start_x))
                let l_t = jr.as_d(case jr.truth(jr.eq(l_length2, jr.JDouble(0.0))) { True -> jr.JInt(0) False -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.add(jr.mul(l_x, l_dx), jr.mul(l_y, l_dy)), l_length2)])]) })
                let l_a = jr.as_d(jr.sub(l_x, jr.mul(l_t, l_dx)))
                let l_b = jr.as_d(jr.sub(l_y, jr.mul(l_t, l_dy)))
                let l_d2 = jr.as_d(jr.add(jr.mul(l_a, l_a), jr.mul(l_b, l_b)))
                case jr.truth(case jr.truth(jr.gt(l_cap, jr.JDouble(0.0))) { True -> jr.gt(l_d2, jr.mul(jr.mul(l_cap, l_cap), l_r2)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_old = jr.as_d(jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_row)), jr.get(l_col)))
                let l_strength = jr.as_d(jr.div(l_r2, jr.call_static("Math", "max_2", [l_d2, jr.JDouble(0.000001)])))
                let l_value = jr.as_d(case jr.truth(l_erase) { True -> jr.call_static("Math", "min_2", [l_old, jr.div(l_d2, l_r2)]) False -> case jr.truth(l_additive) { True -> jr.add(l_old, l_strength) False -> jr.call_static("Math", "max_2", [l_old, l_strength]) } })
                case jr.truth(jr.ne(l_old, l_value)) {
                    True -> {
                    jr.aset(jr.aget(jr.get_field(this, "values"), jr.get(l_row)), jr.get(l_col), l_value)
                    jr.set_field(this, "dirty", jr.JBool(True))
                    jr.set_field(this, "hitboxesDirty", jr.JBool(True))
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

fn c1_m53__spans(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_vertical] = jargs
        let l_across = jr.as_i(case jr.truth(l_vertical) { True -> jr.get_field(this, "height") False -> jr.get_field(this, "width") })
        let l_along = jr.as_i(case jr.truth(l_vertical) { True -> jr.get_field(this, "width") False -> jr.get_field(this, "height") })
        let l_step = jr.as_d(case jr.truth(l_vertical) { True -> jr.get_field(this, "cellHeight") False -> jr.get_field(this, "cellWidth") })
        let l_stride = jr.as_d(case jr.truth(l_vertical) { True -> jr.get_field(this, "cellWidth") False -> jr.get_field(this, "cellHeight") })
        let l_axis = jr.as_i(case jr.truth(l_vertical) { True -> jr.JInt(1) False -> jr.JInt(0) })
        let l_cells = jr.as_i(jr.sub(case jr.truth(l_vertical) { True -> jr.alen(jr.get_field(this, "values")) False -> jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))) }, jr.JInt(1)))
        let l_strips = jr.as_i(jr.sub(case jr.truth(l_vertical) { True -> jr.alen(jr.aget(jr.get_field(this, "values"), jr.JInt(0))) False -> jr.alen(jr.get_field(this, "values")) }, jr.JInt(1)))
        let l_inverse = case jr.truth(jr.not(l_vertical)) { True -> jr.get_field(this, "outside") False -> jr.JBool(False) }
        let l_result = jr.cell(jr.new_array("I", 1, [jr.JInt(128)]))
        let l_size = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_offset = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_offset), l_along) }, fn() { jr.compound(fn() { jr.get(l_offset) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_offset, jv) }) Nil }, fn() {
            let l_index = jr.as_i(jr.to_i(jr.div(jr.to_d(jr.get(l_offset)), l_stride)))
            case jr.truth(jr.ge(l_index, l_strips)) {
                True -> {
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_fraction = jr.as_d(jr.call_static("Math", "min_2", [jr.JInt(1), jr.div(jr.add(jr.rem(jr.to_d(jr.get(l_offset)), l_stride), jr.JDouble(0.5)), l_stride)]))
            let l_start = jr.cell(jr.as_i(jr.JInt(-1)))
            let l_previous = jr.cell(jr.as_d(jr.JDouble(0.0)))
            let l_was_inside = jr.cell(jr.JBool(False))
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_loop("", fn() { jr.le(jr.get(l_i), l_cells) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_lo = jr.as_d(case jr.truth(l_vertical) { True -> jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_i)), l_index) False -> jr.aget(jr.aget(jr.get_field(this, "values"), l_index), jr.get(l_i)) })
                let l_hi = jr.as_d(case jr.truth(l_vertical) { True -> jr.aget(jr.aget(jr.get_field(this, "values"), jr.get(l_i)), jr.add(l_index, jr.JInt(1))) False -> jr.aget(jr.aget(jr.get_field(this, "values"), jr.add(l_index, jr.JInt(1))), jr.get(l_i)) })
                let l_value = jr.as_d(jr.add(l_lo, jr.mul(jr.sub(l_hi, l_lo), l_fraction)))
                let l_inside = jr.ne(l_inverse, jr.ge(l_value, jr.get_field(this, "threshold")))
                case jr.truth(case jr.truth(jr.ne(l_inside, jr.get(l_was_inside))) { True -> jr.JBool(True) False -> case jr.truth(l_inside) { True -> jr.eq(jr.get(l_i), l_cells) False -> jr.JBool(False) } }) {
                    True -> {
                    let l_edge = jr.cell(jr.as_i(jr.JInt(0)))
                    case jr.truth(case jr.truth(l_inside) { True -> jr.get(l_was_inside) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_edge, jr.as_i(l_across))
                        Nil
                    }
                        False -> case jr.truth(jr.eq(jr.get(l_i), jr.JInt(0))) {
                        True -> {
                        jr.set(l_edge, jr.as_i(jr.JInt(0)))
                        Nil
                    }
                        False -> {
                        jr.set(l_edge, jr.as_i(jr.call_static("Math", "min_2", [l_across, jr.to_i(jr.call_static("Math", "round_1", [jr.mul(jr.add(jr.to_d(jr.sub(jr.get(l_i), jr.JInt(1))), jr.div(jr.sub(jr.get_field(this, "threshold"), jr.get(l_previous)), jr.sub(l_value, jr.get(l_previous)))), l_step)]))])))
                        Nil
                    }
                    }
                    }
                    case jr.truth(case jr.truth(l_inside) { True -> jr.not(jr.get(l_was_inside)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set(l_start, jr.as_i(jr.get(l_edge)))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_was_inside, l_inside)
                    case jr.truth(case jr.truth(jr.not(l_inside)) { True -> jr.JBool(True) False -> jr.eq(jr.get(l_i), l_cells) }) {
                        True -> {
                        case jr.truth(jr.gt(jr.add(jr.get(l_size), jr.JInt(4)), jr.alen(jr.get(l_result)))) {
                            True -> {
                            jr.set(l_result, jr.call_static("Arrays", "copyOf_2", [jr.get(l_result), jr.mul(jr.alen(jr.get(l_result)), jr.JInt(2))]))
                            Nil
                        }
                            False -> Nil
                        }
                        let l_end = jr.as_i(case jr.truth(l_inside) { True -> l_across False -> jr.get(l_edge) })
                        let l_thickness = jr.as_i(jr.call_static("Math", "min_2", [jr.JInt(2), jr.sub(l_along, jr.get(l_offset))]))
                        case jr.truth(jr.eq(l_end, jr.get(l_start))) {
                            True -> {
                            jr.set(l_previous, jr.as_d(l_value))
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ge(jr.get(l_size), jr.JInt(4))) { True -> jr.eq(jr.aget(jr.get(l_result), jr.add(jr.sub(jr.get(l_size), jr.JInt(4)), l_axis)), jr.get(l_start)) False -> jr.JBool(False) }) { True -> jr.eq(jr.aget(jr.get(l_result), jr.add(jr.sub(jr.get(l_size), jr.JInt(2)), l_axis)), jr.sub(l_end, jr.get(l_start))) False -> jr.JBool(False) }) { True -> jr.eq(jr.add(jr.aget(jr.get(l_result), jr.sub(jr.sub(jr.get(l_size), jr.JInt(3)), l_axis)), jr.aget(jr.get(l_result), jr.sub(jr.sub(jr.get(l_size), jr.JInt(1)), l_axis))), jr.get(l_offset)) False -> jr.JBool(False) }) {
                            True -> {
                            jr.compound(fn() { jr.aget(jr.get(l_result), jr.sub(jr.sub(jr.get(l_size), jr.JInt(1)), l_axis)) }, fn(jv) { jr.add(jv, l_thickness) }, fn(jv) { jr.aset(jr.get(l_result), jr.sub(jr.sub(jr.get(l_size), jr.JInt(1)), l_axis), jv) })
                            jr.set(l_previous, jr.as_d(l_value))
                            jr.cont("")
                            Nil
                        }
                            False -> Nil
                        }
                        jr.aset(jr.get(l_result), jr.incr(fn() { jr.get(l_size) }, fn(jv) { jr.set(l_size, jv) }, 1, True), jr.as_i(case jr.truth(l_vertical) { True -> jr.get(l_offset) False -> jr.get(l_start) }))
                        jr.aset(jr.get(l_result), jr.incr(fn() { jr.get(l_size) }, fn(jv) { jr.set(l_size, jv) }, 1, True), jr.as_i(case jr.truth(l_vertical) { True -> jr.get(l_start) False -> jr.get(l_offset) }))
                        jr.aset(jr.get(l_result), jr.incr(fn() { jr.get(l_size) }, fn(jv) { jr.set(l_size, jv) }, 1, True), jr.as_i(case jr.truth(l_vertical) { True -> l_thickness False -> jr.sub(l_end, jr.get(l_start)) }))
                        jr.aset(jr.get(l_result), jr.incr(fn() { jr.get(l_size) }, fn(jv) { jr.set(l_size, jv) }, 1, True), jr.as_i(case jr.truth(l_vertical) { True -> jr.sub(l_end, jr.get(l_start)) False -> l_thickness }))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                jr.set(l_previous, jr.as_d(l_value))
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
    jr.call_static("Arrays", "copyOf_2", [jr.get(l_result), jr.get(l_size)])
}

fn c1_m54__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.get_field(this, "dirty")) {
            True -> {
            jr.set_field(this, "runs", jr.call(this, "spans_1", [jr.JBool(False)]))
            case jr.truth(jr.gt(jr.alen(jr.get_field(this, "pixels")), jr.JInt(0))) {
                True -> {
                jr.call_static("Arrays", "fill_2", [jr.get_field(this, "pixels"), jr.JInt(0)])
                jr.set_field(this, "firstRow", jr.as_i(jr.get_field(this, "height")))
                jr.set_field(this, "lastRow", jr.as_i(jr.JInt(0)))
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "runs"))) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
                    let l_top = jr.as_i(jr.aget(jr.get_field(this, "runs"), jr.add(jr.get(l_i), jr.JInt(1))))
                    let l_bottom = jr.as_i(jr.add(l_top, jr.aget(jr.get_field(this, "runs"), jr.add(jr.get(l_i), jr.JInt(3)))))
                    jr.set_field(this, "firstRow", jr.as_i(jr.call_static("Math", "min_2", [jr.get_field(this, "firstRow"), l_top])))
                    jr.set_field(this, "lastRow", jr.as_i(jr.call_static("Math", "max_2", [jr.get_field(this, "lastRow"), l_bottom])))
                    {
                        let l_y = jr.cell(jr.as_i(l_top))
                        jr.for_simple(fn() { jr.lt(jr.get(l_y), l_bottom) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
                        let l_start = jr.as_i(jr.add(jr.mul(jr.get_field(this, "width"), jr.get(l_y)), jr.aget(jr.get_field(this, "runs"), jr.get(l_i))))
                        jr.call_static("Arrays", "fill_4", [jr.get_field(this, "pixels"), l_start, jr.add(l_start, jr.aget(jr.get_field(this, "runs"), jr.add(jr.get(l_i), jr.JInt(2)))), jr.get_field(this, "fill")])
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
            jr.set_field(this, "dirty", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m55__updatehitboxes(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.get_field(this, "hitboxesDirty")) {
            True -> {
            jr.set_field(this, "bounds", jr.call(this, "spans_1", [jr.JBool(True)]))
            jr.set_field(this, "hitboxesDirty", jr.JBool(False))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m56__hitboxes(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "bounds")
}

fn c1_m57__paintfill(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        case jr.truth(jr.gt(jr.get_field(this, "lastRow"), jr.get_field(this, "firstRow"))) {
            True -> {
            jr.call(l_graphics, "drawRGB_8", [jr.get_field(this, "pixels"), jr.mul(jr.get_field(this, "firstRow"), jr.get_field(this, "width")), jr.get_field(this, "width"), jr.JInt(0), jr.get_field(this, "firstRow"), jr.get_field(this, "width"), jr.sub(jr.get_field(this, "lastRow"), jr.get_field(this, "firstRow")), jr.JBool(True)])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m58__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_image, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_spans = jr.get_field(this, "runs")
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_spans)) }, fn() { jr.compound(fn() { jr.get(l_i) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_i, jv) }) Nil }, fn() {
            jr.call(l_image, "region_7", [l_graphics, l_x, l_y, jr.aget(l_spans, jr.get(l_i)), jr.aget(l_spans, jr.add(jr.get(l_i), jr.JInt(1))), jr.aget(l_spans, jr.add(jr.get(l_i), jr.JInt(2))), jr.aget(l_spans, jr.add(jr.get(l_i), jr.JInt(3)))])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit50(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_width, l_height, l_cell_width, l_cell_height] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_cell_width = jr.as_i(l_cell_width)
    let l_cell_height = jr.as_i(l_cell_height)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
        jr.set_field(this, "cellWidth", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_width])))
        jr.set_field(this, "cellHeight", jr.as_d(jr.call_static("Math", "max_2", [jr.JInt(1), l_cell_height])))
        jr.set_field(this, "values", jr.new_array("D", 2, [jr.add(jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.to_d(l_height), jr.get_field(this, "cellHeight"))]))), jr.add(jr.JInt(1), jr.to_i(jr.call_static("Math", "ceil_1", [jr.div(jr.to_d(l_width), jr.get_field(this, "cellWidth"))])))]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDMarchingField",
        "org.allbinary.game.layer.GDMarchingField",
        "Object",
        [],
        False,
        [#("cellWidth", jr.JDouble(0.0)), #("cellHeight", jr.JDouble(0.0)), #("threshold", jr.JDouble(0.0)), #("outside", jr.JBool(False)), #("interpolated", jr.JBool(False)), #("territoryBorder", jr.JDouble(0.0)), #("values", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0)), #("runs", jr.JNull), #("bounds", jr.JNull), #("dirty", jr.JBool(False)), #("hitboxesDirty", jr.JBool(False)), #("pixels", jr.JNull), #("fill", jr.JInt(0)), #("firstRow", jr.JInt(0)), #("lastRow", jr.JInt(0)), #("floodQueue", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("setFill_4", ["int", "int", "int", "int"], False, c1_m19__setfill), 
            jr.Method("fillOpacity_0", [], False, c1_m20__fillopacity), 
            jr.Method("setFillColor_1", ["int"], False, c1_m21__setfillcolor), 
            jr.Method("setFillOpacity_1", ["int"], False, c1_m22__setfillopacity), 
            jr.Method("threshold_0", [], False, c1_m23__threshold), 
            jr.Method("cellWidth_0", [], False, c1_m24__cellwidth), 
            jr.Method("cellHeight_0", [], False, c1_m25__cellheight), 
            jr.Method("fillOutside_0", [], False, c1_m26__filloutside), 
            jr.Method("setInterpolated_1", ["boolean"], False, c1_m27__setinterpolated), 
            jr.Method("setThreshold_1", ["double"], False, c1_m28__setthreshold), 
            jr.Method("setFillOutside_1", ["boolean"], False, c1_m29__setfilloutside), 
            jr.Method("setCellSize_2", ["double", "double"], False, c1_m30__setcellsize), 
            jr.Method("valueAt_2", ["double", "double"], False, c1_m31__valueat), 
            jr.Method("contains_2", ["double", "double"], False, c1_m32__contains), 
            jr.Method("initializeTerritory_1", ["double"], False, c1_m33__initializeterritory), 
            jr.Method("completion_0", [], False, c1_m34__completion), 
            jr.Method("visit_6", ["int", "int", "double", "double", "boolean", "int"], False, c1_m36__visit), 
            jr.Method("flood_6", ["double", "double", "double", "double", "double", "boolean"], False, c1_m37__flood), 
            jr.Method("width_0", [], False, c1_m38__width), 
            jr.Method("height_0", [], False, c1_m39__height), 
            jr.Method("columns_0", [], False, c1_m40__columns), 
            jr.Method("rows_0", [], False, c1_m41__rows), 
            jr.Method("setGridValue_3", ["int", "int", "double"], False, c1_m42__setgridvalue), 
            jr.Method("transform_2", ["double", "double"], False, c1_m43__transform), 
            jr.Method("clamp_2", ["double", "double"], False, c1_m44__clamp), 
            jr.Method("combine_3", ["double", "double", "String"], True, c1_m45__combine), 
            jr.Method("hill_7", ["double", "double", "double", "double", "double", "double", "String"], False, c1_m46__hill), 
            jr.Method("normal_3", ["double", "double", "int"], False, c1_m47__normal), 
            jr.Method("merge_2", ["GDMarchingField", "String"], False, c1_m48__merge), 
            jr.Method("clear_0", [], False, c1_m49__clear), 
            jr.Method("stroke_7", ["double", "double", "double", "double", "double", "double", "boolean"], False, c1_m51__stroke), 
            jr.Method("stroke_8", ["double", "double", "double", "double", "double", "double", "boolean", "boolean"], False, c1_m52__stroke), 
            jr.Method("spans_1", ["boolean"], False, c1_m53__spans), 
            jr.Method("draw_0", [], False, c1_m54__draw), 
            jr.Method("updateHitboxes_0", [], False, c1_m55__updatehitboxes), 
            jr.Method("hitboxes_0", [], False, c1_m56__hitboxes), 
            jr.Method("paintFill_1", ["Graphics"], False, c1_m57__paintfill), 
            jr.Method("paint_4", ["Graphics", "GDWorldImage", "int", "int"], False, c1_m58__paint), 
            jr.Method("jinit_4", ["int", "int", "int", "int"], False, c1_jinit50)],
        c1_jfields,
        c1_jclinit,
    )
}

