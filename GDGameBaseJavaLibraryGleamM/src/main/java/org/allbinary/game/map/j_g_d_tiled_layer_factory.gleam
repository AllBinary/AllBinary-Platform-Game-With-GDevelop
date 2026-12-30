// Generated Code Do Not Modify
// package org.allbinary.game.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDTiledLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_info, l_race_track_data] = jargs
        jr.set_field(this, "useAsMiniAllBinaryTiledLayerLateInit", jr.new("PlacementAllBinaryJ2METiledLayer", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(-1)]), jr.new("TiledLayer", [jr.call(jr.get_field(this, "map"), "getWidth_0", []), jr.call(jr.get_field(this, "map"), "getHeight_0", []), jr.get_field(this, "tileSetImage"), jr.to_i(jr.call(jr.get_field(this, "map"), "getTileWidth_0", [])), jr.to_i(jr.call(jr.get_field(this, "map"), "getTileHeight_0", []))]), jr.call(jr.get_field(this, "tileLayer"), "getMapArray_0", []), jr.call(jr.get_field(this, "debugColor"), "intValue_0", [])]))
    jr.get_field(this, "useAsMiniAllBinaryTiledLayerLateInit")
}

fn c1_m8__getminiinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_race_track_data] = jargs
    jr.get_field(this, "useAsMiniAllBinaryTiledLayerLateInit")
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_layer, l_cell_type_id_to_geographic_map_cell_type, l_map, l_tile_set_image, l_debug_color] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "tileLayer", l_tile_layer)
        jr.set_field(this, "map", l_map)
        jr.set_field(this, "tileSetImage", l_tile_set_image)
        jr.set_field(this, "debugColor", l_debug_color)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDTiledLayerFactory",
        "org.allbinary.game.map.GDTiledLayerFactory",
        "Object",
        ["AllBinaryTiledLayerFactoryInterface"],
        False,
        [#("tileLayer", jr.JNull), #("map", jr.JNull), #("tileSetImage", jr.JNull), #("debugColor", jr.JNull), #("useAsMiniAllBinaryTiledLayerLateInit", jr.JNull)],
        [],
        [
            jr.Method("getInstance_2", ["RaceTrackInfo", "RaceTrackData"], False, c1_m7__getinstance), 
            jr.Method("getMiniInstance_1", ["RaceTrackData"], False, c1_m8__getminiinstance), 
            jr.Method("jinit_5", ["TileLayer", "intArr", "TiledMap", "MidpImage", "BasicColor"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

