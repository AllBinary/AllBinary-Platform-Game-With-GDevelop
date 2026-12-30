// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDPrimitiveDrawingAnimationFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m10__drawing(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_drawing = jr.new("GDPrimitiveDrawing", [])
        jr.set_field(l_drawing, "clearBetweenFrames", jr.get_field(this, "clearBetweenFrames"))
        jr.set_field(l_drawing, "absolute", jr.get_field(this, "absolute"))
        jr.set_field(l_drawing, "filled", jr.get_field(this, "filled"))
        jr.set_field(l_drawing, "outlineSize", jr.as_i(jr.get_field(this, "outlineSize")))
        jr.call(l_drawing, "color_2", [jr.JBool(False), jr.get_field(this, "outlineColor")])
        jr.call(l_drawing, "color_2", [jr.JBool(True), jr.get_field(this, "fillColor")])
    l_drawing
}

fn c1_m11__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_instance_id] = jargs
    let l_instance_id = jr.as_i(l_instance_id)
    jr.call(this, "drawing_0", [])
}

fn c1_m12__getinstanceanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface] = jargs
    jr.call(this, "drawing_0", [])
}

fn c1_m13__setinitialscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_properties] = jargs
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.this_init("GDPrimitiveDrawingAnimationFactory", this, [jr.JBool(False), jr.JBool(True), jr.JInt(1), jr.JInt(0), jr.JInt(jr.wrap_i(0xffffff))])
    this
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_absolute, l_filled, l_outline_size, l_outline_color, l_fill_color] = jargs
    let l_outline_size = jr.as_i(l_outline_size)
    let l_outline_color = jr.as_i(l_outline_color)
    let l_fill_color = jr.as_i(l_fill_color)
        jr.this_init("GDPrimitiveDrawingAnimationFactory", this, [l_absolute, l_filled, l_outline_size, l_outline_color, l_fill_color, jr.JBool(True)])
    this
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_absolute, l_filled, l_outline_size, l_outline_color, l_fill_color, l_clear_between_frames] = jargs
    let l_outline_size = jr.as_i(l_outline_size)
    let l_outline_color = jr.as_i(l_outline_color)
    let l_fill_color = jr.as_i(l_fill_color)
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "clearBetweenFrames", l_clear_between_frames)
        jr.set_field(this, "absolute", l_absolute)
        jr.set_field(this, "filled", l_filled)
        jr.set_field(this, "outlineSize", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), l_outline_size])))
        jr.set_field(this, "outlineColor", jr.as_i(l_outline_color))
        jr.set_field(this, "fillColor", jr.as_i(l_fill_color))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDPrimitiveDrawingAnimationFactory",
        "org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory",
        "Object",
        ["AnimationInterfaceFactoryInterface", "ProceduralAnimationInterfaceFactoryInterface"],
        False,
        [#("clearBetweenFrames", jr.JBool(False)), #("absolute", jr.JBool(False)), #("filled", jr.JBool(False)), #("outlineSize", jr.JInt(0)), #("outlineColor", jr.JInt(0)), #("fillColor", jr.JInt(0))],
        [],
        [
            jr.Method("drawing_0", [], False, c1_m10__drawing), 
            jr.Method("getInstance_1", ["int"], False, c1_m11__getinstance), 
            jr.Method("getInstanceAnimation_1", ["Animation"], False, c1_m12__getinstanceanimation), 
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c1_m13__setinitialscale), 
            jr.Method("jinit_0", [], False, c1_jinit7), 
            jr.Method("jinit_5", ["boolean", "boolean", "int", "int", "int"], False, c1_jinit8), 
            jr.Method("jinit_6", ["boolean", "boolean", "int", "int", "int", "boolean"], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}

