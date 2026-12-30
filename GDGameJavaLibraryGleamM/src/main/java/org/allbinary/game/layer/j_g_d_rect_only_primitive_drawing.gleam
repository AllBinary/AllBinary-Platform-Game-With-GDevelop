// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRectOnlyPrimitiveDrawing

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "rectangleFilledAnimation", jr.new("ARectangleFilledAnimation", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__nextframe(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_m6__addfillcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_color] = jargs
        jr.call(jr.get_field(this, "rectangleFilledAnimation"), "setBasicColorP_1", [l_basic_color])
    jr.JNull
}

fn c1_m7__addfillrectangle(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_x2, l_y2] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_x2 = jr.as_i(l_x2)
    let l_y2 = jr.as_i(l_y2)
        jr.set_field(jr.get_field(this, "rectangleFilledAnimation"), "x", l_x)
        jr.set_field(jr.get_field(this, "rectangleFilledAnimation"), "y", l_y)
        jr.call(jr.get_field(this, "rectangleFilledAnimation"), "setWidth_1", [jr.sub(l_x2, l_x)])
        jr.call(jr.get_field(this, "rectangleFilledAnimation"), "setHeight_1", [jr.sub(l_y2, l_y)])
    jr.JNull
}

fn c1_m8__paintxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        jr.call(jr.get_field(this, "rectangleFilledAnimation"), "paintXY_3", [l_graphics, jr.get_field(this, "x"), jr.get_field(this, "y")])
    jr.JNull
}

fn c1_m9__paintthreedxyz(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
        "GDRectOnlyPrimitiveDrawing",
        "org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing",
        "Animation",
        [],
        False,
        [#("logUtil", jr.JNull), #("rectangleFilledAnimation", jr.JNull), #("x", jr.JInt(0)), #("y", jr.JInt(0))],
        [],
        [
            jr.Method("nextFrame_0", [], False, c1_m5__nextframe), 
            jr.Method("addFillColor_1", ["BasicColor"], False, c1_m6__addfillcolor), 
            jr.Method("addFillRectangle_4", ["int", "int", "int", "int"], False, c1_m7__addfillrectangle), 
            jr.Method("paintXY_3", ["Graphics", "int", "int"], False, c1_m8__paintxy), 
            jr.Method("paintThreedXYZ_4", ["Graphics", "int", "int", "int"], False, c1_m9__paintthreedxyz), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

