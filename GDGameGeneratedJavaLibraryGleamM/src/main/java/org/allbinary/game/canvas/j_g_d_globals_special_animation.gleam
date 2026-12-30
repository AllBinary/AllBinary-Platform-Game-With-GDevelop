// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGlobalsSpecialAnimation

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDGlobalsSpecialAnimation", "instance", jr.new("GDGlobalsSpecialAnimation", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDGlobalsSpecialAnimation", "instance")
}

fn c1_m10__process(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
        jr.try_catch(fn() {
            let l_size = jr.as_i(jr.JInt(0))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "commonStrings"), "PROCESS"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_m11__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_basic_color_util = jr.call_static("BasicColorSetUtil", "getInstance_0", [])
        jr.call(l_basic_color_util, "setBasicColorP3_3", [l_graphics, jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", [])])
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDSpecialAnimation", this, [])
    c1_jfields(this)
        jr.call(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_inherited(this, "GDGlobalsSpecialAnimation", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGlobalsSpecialAnimation",
        "org.allbinary.game.canvas.GDGlobalsSpecialAnimation",
        "GDSpecialAnimation",
        [],
        False,
        [#("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("pointFactory", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("process_1", ["long"], False, c1_m10__process), 
            jr.Method("paint_3", ["Graphics", "int", "int"], False, c1_m11__paint), 
            jr.Method("jinit_0", [], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}


