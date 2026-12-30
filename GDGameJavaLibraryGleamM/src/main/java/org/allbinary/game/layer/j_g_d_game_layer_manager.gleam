// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameLayerManager

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "geographicMapInterfaceArray", jr.get_static("BasicGeographicMap", "NULL_BASIC_GEOGRAPHIC_MAP_ARRAY"))
    jr.set_field(this, "geographicMapCellTypeArray", jr.get_static("GeographicMapCellType", "NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY"))
    jr.set_field(this, "layout", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__remove(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layer_interface] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_layer_interface, jr.JNull)) {
            True -> {
            jr.call(jr.get_inherited(this, "GDGameLayerManager", "logUtil"), "putF_3", [jr.JStr("Remove: null"), this, jr.JStr("remove")])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call_super("AllBinaryGameLayerManager", this, "remove_1", [l_layer_interface])
        jr.JNull
    })
}

fn c1_m7__getgeographicmapinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapInterfaceArray")
}

fn c1_m8__setgeographicmapinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array] = jargs
        let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
        jr.call(jr.get_inherited(this, "GDGameLayerManager", "logUtil"), "putF_3", [jr.add(jr.get_field(l_common_strings, "START"), this), this, jr.get_field(l_common_strings, "PROCESS")])
        jr.set_field(this, "geographicMapInterfaceArray", l_geographic_map_interface_array)
        jr.set_field(this, "geographicMapCellTypeArray", jr.new_array("L", 1, [jr.alen(jr.get_field(this, "geographicMapInterfaceArray"))]))
        let l_geographic_map_event_handler = jr.call_static("GeographicMapEventHandler", "getInstance_0", [])
        jr.call(l_geographic_map_event_handler, "fireEvent_0", [])
        jr.call(l_geographic_map_event_handler, "removeAllListeners_0", [])
    jr.JNull
}

fn c1_m9__geographicmapcelltypearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "geographicMapCellTypeArray")
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_background_basic_color, l_foreground_basic_color, l_game_info] = jargs
        jr.super_init("AllBinaryGameLayerManager", this, [l_background_basic_color, l_foreground_basic_color, l_game_info])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameLayerManager",
        "org.allbinary.game.layer.GDGameLayerManager",
        "AllBinaryGameLayerManager",
        ["GeographicMapCompositeInterface"],
        False,
        [#("geographicMapInterfaceArray", jr.JNull), #("geographicMapCellTypeArray", jr.JNull), #("layout", jr.JInt(0))],
        [#("MAX_LEVEL", jr.as_i(jr.JInt(7)))],
        [
            jr.Method("remove_1", ["AllBinaryLayer"], False, c1_m6__remove), 
            jr.Method("getGeographicMapInterface_0", [], False, c1_m7__getgeographicmapinterface), 
            jr.Method("setGeographicMapInterface_1", ["BasicGeographicMapArr"], False, c1_m8__setgeographicmapinterface), 
            jr.Method("geographicMapCellTypeArray_0", [], False, c1_m9__geographicmapcelltypearray), 
            jr.Method("jinit_3", ["BasicColor", "BasicColor", "GameInfo"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

