// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDMutableGrid

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "ids", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "source", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "picture", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.set_field(this, "solid", jr.new_array("Z", 1, [jr.JInt(0)]))
    jr.set_field(this, "bounds", jr.new_array("I", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDMutableGrid", "EMPTY", jr.new("GDMutableGrid", []))
    jr.JNull
}

fn c1_m13__copycell(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_at] = jargs
    let l_at = jr.as_i(l_at)
        let l_id = jr.as_i(jr.aget(jr.get_field(this, "ids"), l_at))
        let l_across = jr.as_i(jr.div(jr.get_field(this, "stride"), jr.get_field(this, "size")))
        let l_from = jr.as_i(jr.mul(jr.add(jr.mul(jr.div(l_id, l_across), jr.get_field(this, "stride")), jr.rem(l_id, l_across)), jr.get_field(this, "size")))
        let l_width = jr.as_i(jr.mul(jr.get_field(this, "columns"), jr.get_field(this, "size")))
        let l_to = jr.as_i(jr.mul(jr.add(jr.mul(jr.div(l_at, jr.get_field(this, "columns")), l_width), jr.rem(l_at, jr.get_field(this, "columns"))), jr.get_field(this, "size")))
        {
            let l_y = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_y), jr.get_field(this, "size")) }, fn() { jr.incr(fn() { jr.get(l_y) }, fn(jv) { jr.set(l_y, jv) }, 1, True) Nil }, fn() {
            case jr.truth(jr.lt(l_id, jr.JInt(0))) {
                True -> {
                jr.call_static("Arrays", "fill_4", [jr.get_field(this, "picture"), jr.add(l_to, jr.mul(jr.get(l_y), l_width)), jr.add(jr.add(l_to, jr.mul(jr.get(l_y), l_width)), jr.get_field(this, "size")), jr.JInt(0)])
                Nil
            }
                False -> {
                jr.call_static("System", "arraycopy_5", [jr.get_field(this, "source"), jr.add(l_from, jr.mul(jr.get(l_y), jr.get_field(this, "stride"))), jr.get_field(this, "picture"), jr.add(l_to, jr.mul(jr.get(l_y), l_width)), jr.get_field(this, "size")])
                Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m14__rebuild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map] = jargs
        jr.call(jr.aget(jr.get_field(l_map, "worldImage"), jr.JInt(0)), "setFrame_1", [jr.get_field(this, "picture")])
        let l_rectangles = jr.new_array("I", 1, [jr.mul(jr.alen(jr.get_field(this, "ids")), jr.JInt(4))])
        let l_used = jr.cell(jr.as_i(jr.JInt(0)))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "ids"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_id = jr.as_i(jr.aget(jr.get_field(this, "ids"), jr.get(l_i)))
            case jr.truth(case jr.truth(jr.lt(l_id, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.not(jr.aget(jr.get_field(this, "solid"), l_id)) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_x = jr.as_i(jr.rem(jr.get(l_i), jr.get_field(this, "columns")))
            let l_y = jr.as_i(jr.div(jr.get(l_i), jr.get_field(this, "columns")))
            let l_left = jr.as_i(jr.div(jr.mul(l_x, jr.get_field(jr.get_field(l_map, "gdObject"), "width")), jr.get_field(this, "columns")))
            let l_top = jr.as_i(jr.div(jr.mul(l_y, jr.get_field(jr.get_field(l_map, "gdObject"), "height")), jr.get_field(this, "rows")))
            jr.aset(l_rectangles, jr.incr(fn() { jr.get(l_used) }, fn(jv) { jr.set(l_used, jv) }, 1, True), jr.as_i(l_left))
            jr.aset(l_rectangles, jr.incr(fn() { jr.get(l_used) }, fn(jv) { jr.set(l_used, jv) }, 1, True), jr.as_i(l_top))
            jr.aset(l_rectangles, jr.incr(fn() { jr.get(l_used) }, fn(jv) { jr.set(l_used, jv) }, 1, True), jr.as_i(jr.sub(jr.div(jr.mul(jr.add(l_x, jr.JInt(1)), jr.get_field(jr.get_field(l_map, "gdObject"), "width")), jr.get_field(this, "columns")), l_left)))
            jr.aset(l_rectangles, jr.incr(fn() { jr.get(l_used) }, fn(jv) { jr.set(l_used, jv) }, 1, True), jr.as_i(jr.sub(jr.div(jr.mul(jr.add(l_y, jr.JInt(1)), jr.get_field(jr.get_field(l_map, "gdObject"), "height")), jr.get_field(this, "rows")), l_top)))
            Nil
        })
            Nil
        }
        jr.set_field(this, "bounds", jr.call_static("Arrays", "copyOf_2", [l_rectangles, jr.get(l_used)]))
        jr.set_field(l_map, "tileSurfaces", jr.call_static("Arrays", "copyOf_2", [jr.get_field(this, "bounds"), jr.alen(jr.get_field(this, "bounds"))]))
        {
            let l_r = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_r), jr.get(l_used)) }, fn() { jr.compound(fn() { jr.get(l_r) }, fn(jv) { jr.add(jv, jr.JInt(4)) }, fn(jv) { jr.set(l_r, jv) }) Nil }, fn() {
            jr.compound(fn() { jr.aget(jr.get_field(l_map, "tileSurfaces"), jr.add(jr.get(l_r), jr.JInt(2))) }, fn(jv) { jr.add(jv, jr.aget(jr.get_field(l_map, "tileSurfaces"), jr.get(l_r))) }, fn(jv) { jr.aset(jr.get_field(l_map, "tileSurfaces"), jr.add(jr.get(l_r), jr.JInt(2)), jv) })
            jr.compound(fn() { jr.aget(jr.get_field(l_map, "tileSurfaces"), jr.add(jr.get(l_r), jr.JInt(3))) }, fn(jv) { jr.add(jv, jr.aget(jr.get_field(l_map, "tileSurfaces"), jr.add(jr.get(l_r), jr.JInt(1)))) }, fn(jv) { jr.aset(jr.get_field(l_map, "tileSurfaces"), jr.add(jr.get(l_r), jr.JInt(3)), jv) })
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m15__at(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_cursor] = jargs
    jr.method(fn() {
            let l_x = jr.as_i(jr.sub(jr.call(jr.get_field(l_cursor, "gdObject"), "CenterX_0", []), jr.call(jr.get_field(l_map, "gdObject"), "X_0", [])))
            let l_y = jr.as_i(jr.sub(jr.call(jr.get_field(l_cursor, "gdObject"), "CenterY_0", []), jr.call(jr.get_field(l_map, "gdObject"), "Y_0", [])))
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_x, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_y, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_x, jr.get_field(jr.get_field(l_map, "gdObject"), "width")) }) { True -> jr.JBool(True) False -> jr.ge(l_y, jr.get_field(jr.get_field(l_map, "gdObject"), "height")) }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(-1)))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.as_i(jr.add(jr.mul(jr.div(jr.mul(l_y, jr.get_field(this, "rows")), jr.get_field(jr.get_field(l_map, "gdObject"), "height")), jr.get_field(this, "columns")), jr.div(jr.mul(l_x, jr.get_field(this, "columns")), jr.get_field(jr.get_field(l_map, "gdObject"), "width")))))
        jr.JNull
    })
}

fn c1_m16__id(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_cell] = jargs
    let l_cell = jr.as_i(l_cell)
    jr.as_i(case jr.truth(case jr.truth(jr.lt(l_cell, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_cell, jr.alen(jr.get_field(this, "ids"))) }) { True -> jr.JInt(-1) False -> jr.aget(jr.get_field(this, "ids"), l_cell) })
}

fn c1_m17__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_cell, l_value] = jargs
    let l_cell = jr.as_i(l_cell)
    let l_value = jr.as_i(l_value)
    jr.method(fn() {
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_cell, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_cell, jr.alen(jr.get_field(this, "ids"))) }) { True -> jr.JBool(True) False -> jr.lt(l_value, jr.JInt(-1)) }) { True -> jr.JBool(True) False -> jr.ge(l_value, jr.alen(jr.get_field(this, "solid"))) }) { True -> jr.JBool(True) False -> jr.eq(jr.aget(jr.get_field(this, "ids"), l_cell), l_value) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.aset(jr.get_field(this, "ids"), l_cell, jr.as_i(l_value))
            jr.call(this, "copyCell_1", [l_cell])
            jr.call(this, "rebuild_1", [l_map])
        jr.JNull
    })
}

fn c1_m18__snap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_cursor, l_cell] = jargs
    let l_cell = jr.as_i(l_cell)
    jr.method(fn() {
            case jr.truth(jr.lt(l_cell, jr.JInt(0))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_x = jr.as_i(jr.add(jr.call(jr.get_field(l_map, "gdObject"), "X_0", []), jr.div(jr.mul(jr.add(jr.mul(jr.JInt(2), jr.rem(l_cell, jr.get_field(this, "columns"))), jr.JInt(1)), jr.get_field(jr.get_field(l_map, "gdObject"), "width")), jr.mul(jr.JInt(2), jr.get_field(this, "columns")))))
            let l_y = jr.as_i(jr.add(jr.call(jr.get_field(l_map, "gdObject"), "Y_0", []), jr.div(jr.mul(jr.add(jr.mul(jr.JInt(2), jr.div(l_cell, jr.get_field(this, "columns"))), jr.JInt(1)), jr.get_field(jr.get_field(l_map, "gdObject"), "height")), jr.mul(jr.JInt(2), jr.get_field(this, "rows")))))
            jr.call(l_cursor, "setPosition_3", [jr.sub(l_x, jr.div(jr.get_field(jr.get_field(l_cursor, "gdObject"), "width"), jr.JInt(2))), jr.sub(l_y, jr.div(jr.get_field(jr.get_field(l_cursor, "gdObject"), "height"), jr.JInt(2))), jr.call(l_cursor, "getZP_0", [])])
            jr.call(l_cursor, "updateGDObject_1", [jr.JInt(0)])
        jr.JNull
    })
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_map, l_resource, l_columns, l_rows, l_size, l_cells, l_collision] = jargs
    let l_columns = jr.as_i(l_columns)
    let l_rows = jr.as_i(l_rows)
    let l_size = jr.as_i(l_size)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "columns", jr.as_i(l_columns))
        jr.set_field(this, "rows", jr.as_i(l_rows))
        jr.set_field(this, "size", jr.as_i(l_size))
        let l_image = jr.call_static("GDWorldImage", "load_1", [l_resource])
        jr.set_field(this, "stride", jr.as_i(jr.call(l_image, "getWidth_0", [])))
        jr.set_field(this, "source", jr.new_array("I", 1, [jr.mul(jr.get_field(this, "stride"), jr.call(l_image, "getHeight_0", []))]))
        jr.call(l_image, "getRGB_7", [jr.get_field(this, "source"), jr.JInt(0), jr.get_field(this, "stride"), jr.JInt(0), jr.JInt(0), jr.get_field(this, "stride"), jr.call(l_image, "getHeight_0", [])])
        jr.set_field(this, "solid", jr.new_array("Z", 1, [jr.mul(jr.div(jr.get_field(this, "stride"), l_size), jr.div(jr.call(l_image, "getHeight_0", []), l_size))]))
        jr.for_each_simple(jr.call(l_collision, "split_1", [jr.JStr(",")]), fn(l_token) { {
            case jr.truth(jr.not(jr.call(jr.call(l_token, "trim_0", []), "isEmpty_0", []))) {
                True -> {
                jr.aset(jr.get_field(this, "solid"), jr.call_static("Integer", "parseInt_1", [jr.call(l_token, "trim_0", [])]), jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        jr.set_field(this, "picture", jr.new_array("I", 1, [jr.mul(jr.mul(jr.mul(l_columns, l_rows), l_size), l_size)]))
        let l_tokens = jr.call(l_cells, "split_1", [jr.JStr(",")])
        case jr.truth(jr.ne(jr.alen(l_tokens), jr.mul(l_columns, l_rows))) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.JStr("Bad grid length")]))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "ids", jr.new_array("I", 1, [jr.alen(l_tokens)]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "ids"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            jr.aset(jr.get_field(this, "ids"), jr.get(l_i), jr.as_i(jr.call_static("Integer", "parseInt_1", [jr.aget(l_tokens, jr.get(l_i))])))
            jr.call(this, "copyCell_1", [jr.get(l_i)])
            Nil
        })
            Nil
        }
        jr.call(this, "rebuild_1", [l_map])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDMutableGrid",
        "org.allbinary.game.layer.GDMutableGrid",
        "Object",
        [],
        False,
        [#("columns", jr.JInt(0)), #("rows", jr.JInt(0)), #("size", jr.JInt(0)), #("stride", jr.JInt(0)), #("ids", jr.JNull), #("source", jr.JNull), #("picture", jr.JNull), #("solid", jr.JNull), #("bounds", jr.JNull)],
        [#("EMPTY", jr.JNull)],
        [
            jr.Method("copyCell_1", ["int"], False, c1_m13__copycell), 
            jr.Method("rebuild_1", ["GDGameLayer"], False, c1_m14__rebuild), 
            jr.Method("at_2", ["GDGameLayer", "GDGameLayer"], False, c1_m15__at), 
            jr.Method("id_1", ["int"], False, c1_m16__id), 
            jr.Method("set_3", ["GDGameLayer", "int", "int"], False, c1_m17__set), 
            jr.Method("snap_3", ["GDGameLayer", "GDGameLayer", "int"], False, c1_m18__snap), 
            jr.Method("jinit_0", [], False, c1_jinit11), 
            jr.Method("jinit_7", ["GDGameLayer", "String", "int", "int", "int", "String", "String"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

