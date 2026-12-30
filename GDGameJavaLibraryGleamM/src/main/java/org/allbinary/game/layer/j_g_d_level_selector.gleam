// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLevelSelector

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stars", jr.new_array("L", 1, [jr.JInt(0)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDLevelSelector", "NONE", jr.new("GDLevelSelector", []))
    jr.JNull
}

fn c1_m13__setstars(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_values] = jargs
        jr.set_field(this, "stars", l_values)
    jr.JNull
}

fn c1_m14__gotolevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        case jr.truth(jr.gt(jr.get_field(this, "slots"), jr.JInt(0))) {
            True -> {
            jr.set_field(this, "page", jr.as_i(jr.div(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.call_static("Math", "min_2", [l_level, jr.get_field(this, "total")]), jr.JInt(1))]), jr.get_field(this, "slots"))))
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m15__click(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.add(jr.get_field(this, "slots"), jr.JInt(2))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_dx = jr.as_i(jr.sub(l_x, jr.aget(jr.get_field(this, "positions"), jr.mul(jr.get(l_i), jr.JInt(2)))))
            let l_dy = jr.as_i(jr.sub(l_y, jr.aget(jr.get_field(this, "positions"), jr.add(jr.mul(jr.get(l_i), jr.JInt(2)), jr.JInt(1)))))
            let l_size = jr.as_i(case jr.truth(jr.lt(jr.get(l_i), jr.get_field(this, "slots"))) { True -> jr.JInt(96) False -> jr.JInt(64) })
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.lt(l_dx, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.lt(l_dy, jr.JInt(0)) }) { True -> jr.JBool(True) False -> jr.ge(l_dx, l_size) }) { True -> jr.JBool(True) False -> jr.ge(l_dy, l_size) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(jr.get(l_i), jr.get_field(this, "slots"))) {
                True -> {
                jr.set_field(this, "page", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.sub(jr.get_field(this, "page"), jr.JInt(1))])))
                Nil
            }
                False -> case jr.truth(jr.gt(jr.get(l_i), jr.get_field(this, "slots"))) {
                True -> {
                case jr.truth(jr.lt(jr.mul(jr.add(jr.get_field(this, "page"), jr.JInt(1)), jr.get_field(this, "slots")), jr.get_field(this, "total"))) {
                    True -> {
                    jr.incr(fn() { jr.get_field(this, "page") }, fn(jv) { jr.set_field(this, "page", jv) }, 1, True)
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                let l_level = jr.as_i(jr.add(jr.add(jr.mul(jr.get_field(this, "page"), jr.get_field(this, "slots")), jr.get(l_i)), jr.JInt(1)))
                case jr.truth(case jr.truth(jr.le(l_level, jr.get_field(this, "unlocked"))) { True -> jr.le(l_level, jr.get_field(this, "total")) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set_field(this, "chosen", jr.as_i(l_level))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
            }
            }
            jr.ret(jr.JNull)
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m16__region(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_index, l_width, l_height, l_x, l_y] = jargs
    let l_index = jr.as_i(l_index)
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(l_graphics, "drawRegion_9", [jr.aget(jr.get_field(this, "atlas"), jr.JInt(0)), jr.mul(jr.rem(l_index, jr.JInt(10)), jr.JInt(96)), jr.mul(jr.div(l_index, jr.JInt(10)), jr.JInt(96)), l_width, l_height, jr.JInt(0), l_x, l_y, jr.bor(jr.get_static("Graphics", "TOP"), jr.get_static("Graphics", "LEFT"))])
    jr.JNull
}

fn c1_m17__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.get_field(this, "slots")) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_level = jr.as_i(jr.add(jr.add(jr.mul(jr.get_field(this, "page"), jr.get_field(this, "slots")), jr.get(l_i)), jr.JInt(1)))
            case jr.truth(jr.gt(l_level, jr.get_field(this, "total"))) {
                True -> {
                jr.brk("")
                Nil
            }
                False -> Nil
            }
            let l_left = jr.as_i(jr.add(l_x, jr.aget(jr.get_field(this, "positions"), jr.mul(jr.JInt(2), jr.get(l_i)))))
            let l_top = jr.as_i(jr.add(l_y, jr.aget(jr.get_field(this, "positions"), jr.add(jr.mul(jr.JInt(2), jr.get(l_i)), jr.JInt(1)))))
            jr.call(this, "region_6", [l_graphics, case jr.truth(jr.le(l_level, jr.get_field(this, "unlocked"))) { True -> l_level False -> jr.JInt(0) }, jr.JInt(96), jr.JInt(96), l_left, l_top])
            case jr.truth(jr.get_field(this, "showStars")) {
                True -> {
                let l_score = jr.as_i(case jr.truth(case jr.truth(jr.le(l_level, jr.alen(jr.get_field(this, "stars")))) { True -> jr.instance_of(jr.aget(jr.get_field(this, "stars"), jr.sub(l_level, jr.JInt(1))), "Number") False -> jr.JBool(False) }) { True -> jr.call(jr.aget(jr.get_field(this, "stars"), jr.sub(l_level, jr.JInt(1))), "intValue_0", []) False -> jr.JInt(0) })
                jr.call(this, "region_6", [l_graphics, jr.add(jr.add(jr.get_field(this, "total"), jr.JInt(1)), jr.call_static("Math", "max_2", [jr.JInt(0), jr.call_static("Math", "min_2", [jr.JInt(3), l_score])])), jr.JInt(91), jr.JInt(35), jr.add(l_left, jr.JInt(2)), jr.add(l_top, jr.JInt(98))])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        case jr.truth(jr.gt(jr.get_field(this, "total"), jr.get_field(this, "slots"))) {
            True -> {
            jr.call(this, "region_6", [l_graphics, jr.add(jr.add(jr.get_field(this, "total"), jr.JInt(7)), jr.get_field(this, "page")), jr.JInt(96), jr.JInt(40), jr.add(l_x, jr.aget(jr.get_field(this, "positions"), jr.sub(jr.alen(jr.get_field(this, "positions")), jr.JInt(2)))), jr.add(l_y, jr.aget(jr.get_field(this, "positions"), jr.sub(jr.alen(jr.get_field(this, "positions")), jr.JInt(1))))])
            {
                let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.JInt(2)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_offset = jr.as_i(jr.mul(jr.JInt(2), jr.add(jr.get_field(this, "slots"), jr.get(l_i))))
                jr.call(this, "region_6", [l_graphics, jr.add(jr.add(jr.get_field(this, "total"), jr.JInt(5)), jr.get(l_i)), jr.JInt(64), jr.JInt(64), jr.add(l_x, jr.aget(jr.get_field(this, "positions"), l_offset)), jr.add(l_y, jr.aget(jr.get_field(this, "positions"), jr.add(l_offset, jr.JInt(1))))])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit11(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "positions", jr.new_array("I", 1, [jr.JInt(0)]))
        jr.set_field(this, "total", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "slots", jr.as_i(jr.JInt(0)))
        jr.set_field(this, "atlas", jr.new_array("L", 1, [jr.JInt(0)]))
        jr.set_field(this, "showStars", jr.JBool(False))
    this
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_resource, l_count, l_available, l_show_stars, l_positions] = jargs
    let l_count = jr.as_i(l_count)
    let l_available = jr.as_i(l_available)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "positions", l_positions)
        jr.set_field(this, "total", jr.as_i(l_count))
        jr.set_field(this, "unlocked", jr.as_i(l_available))
        jr.set_field(this, "slots", jr.as_i(jr.sub(jr.div(jr.alen(l_positions), jr.JInt(2)), jr.JInt(3))))
        jr.set_field(this, "showStars", l_show_stars)
        jr.set_field(this, "atlas", jr.array_of("L", [jr.call_static("GDWorldImage", "load_1", [l_resource])]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLevelSelector",
        "org.allbinary.game.layer.GDLevelSelector",
        "Object",
        [],
        False,
        [#("positions", jr.JNull), #("total", jr.JInt(0)), #("slots", jr.JInt(0)), #("atlas", jr.JNull), #("showStars", jr.JBool(False)), #("stars", jr.JNull), #("unlocked", jr.JInt(0)), #("chosen", jr.JInt(0)), #("page", jr.JInt(0))],
        [#("NONE", jr.JNull)],
        [
            jr.Method("setStars_1", ["ObjectArr"], False, c1_m13__setstars), 
            jr.Method("goToLevel_1", ["int"], False, c1_m14__gotolevel), 
            jr.Method("click_2", ["int", "int"], False, c1_m15__click), 
            jr.Method("region_6", ["Graphics", "int", "int", "int", "int", "int"], False, c1_m16__region), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m17__paint), 
            jr.Method("jinit_0", [], False, c1_jinit11), 
            jr.Method("jinit_5", ["String", "int", "int", "boolean", "intArr"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

