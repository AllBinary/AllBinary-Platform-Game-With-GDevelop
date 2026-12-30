// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class PlacementAllBinaryJ2METiledLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "colorArray", jr.array_of("I", [jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "RED"), "intValue_0", []), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "GREEN"), "intValue_0", []), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "YELLOW"), "intValue_0", []), jr.call(jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLUE"), "intValue_0", [])]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m2__setposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        jr.call_super("AllBinaryJ2METiledLayer", this, "setPosition_3", [l_x, l_y, l_z])
    jr.JNull
}

fn c1_m3__paint(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
        jr.call_super("AllBinaryJ2METiledLayer", this, "paint_1", [l_graphics])
    jr.JNull
}

fn c1_m5__paintplacementdebug(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_graphics] = jargs
    jr.JNull
}

fn c1_jinit1(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_data_id, l_tiled_layer, l_i___map2_d_array, l_debug_color] = jargs
    let l_debug_color = jr.as_i(l_debug_color)
        jr.super_init("AllBinaryJ2METiledLayer", this, [l_data_id, l_tiled_layer, l_i___map2_d_array, l_debug_color])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "PlacementAllBinaryJ2METiledLayer",
        "org.allbinary.game.layer.PlacementAllBinaryJ2METiledLayer",
        "AllBinaryJ2METiledLayer",
        [],
        False,
        [#("colorArray", jr.JNull)],
        [],
        [
            jr.Method("setPosition_3", ["int", "int", "int"], False, c1_m2__setposition), 
            jr.Method("paint_1", ["Graphics"], False, c1_m3__paint), 
            jr.Method("paintPlacementDebug_1", ["Graphics"], False, c1_m5__paintplacementdebug), 
            jr.Method("jinit_4", ["Integer", "TiledLayer", "intArrArr", "int"], False, c1_jinit1)],
        c1_jfields,
        c1_jclinit,
    )
}

