// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPrimitiveDrawingLinesOnly

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "NULL_ALLBINARY_LAYER", jr.get_static("AllBinaryLayer", "NULL_ALLBINARY_LAYER"))
    jr.set_field(this, "colorAnimation", jr.new("Animation", []))
    jr.set_field(this, "linePathAnimation", jr.new("LinePathAnimation", []))
    jr.set_field(this, "pointList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m8__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "pointList"), "clear_0", [])
    jr.JNull
}

fn c1_m9__addfillcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call(jr.get_field(this, "colorAnimation"), "setBasicColorP_1", [l_basic_color])
    jr.JNull
}

fn c1_m10__addlinev2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_x2, l_y2, l_thickness] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
    let l_thickness = jr.as_i(l_thickness)
        jr.call(jr.get_field(this, "pointList"), "add_1", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l_x, l_y])])
        jr.call(jr.get_field(this, "pointList"), "add_1", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [l_x2, l_y2])])
    jr.JNull
}

fn c1_m11__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "colorAnimation"), "paintXY_3", [l_graphics, l_x, l_y])
        let l_size = jr.as_i(jr.call(jr.get_field(this, "pointList"), "size_0", []))
        let l_point = jr.cell(jr.JNull)
        let l_next_point = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.compound(fn() { jr.get(l_index) }, fn(jv) { jr.add(jv, jr.JInt(2)) }, fn(jv) { jr.set(l_index, jv) }) Nil }, fn() {
            jr.set(l_point, jr.call(jr.get_field(this, "pointList"), "get_1", [jr.sub(jr.get(l_index), jr.JInt(1))]))
            jr.set(l_next_point, jr.call(jr.get_field(this, "pointList"), "get_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "linePathAnimation"), "paint_4", [l_graphics, jr.get(l_point), jr.get(l_next_point), jr.get_field(this, "NULL_ALLBINARY_LAYER")])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m12__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Animation", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPrimitiveDrawingLinesOnly",
        "org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly",
        "Animation",
        [],
        False,
        [#("logUtil", jr.JNull), #("pointFactory", jr.JNull), #("NULL_ALLBINARY_LAYER", jr.JNull), #("colorAnimation", jr.JNull), #("linePathAnimation", jr.JNull), #("pointList", jr.JNull)],
        [],
        [
            jr.Method("nextFrame_0", [], False, c1_m7__nextframe), 
            jr.Method("clear_0", [], False, c1_m8__clear), 
            jr.Method("addFillColor_1", ["BasicColor"], False, c1_m9__addfillcolor), 
            jr.Method("addLineV2_5", ["int", "int", "int", "int", "int"], False, c1_m10__addlinev2), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m11__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m12__paintthreedxyz), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

