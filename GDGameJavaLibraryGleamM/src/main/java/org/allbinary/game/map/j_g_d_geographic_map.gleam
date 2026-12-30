// Generated Code Do Not Modify
// package org.allbinary.game.map
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGeographicMap

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m7__getmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "map")
}

fn c1_m8__createanimationtiles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_list] = jargs
        let l_tile_set_list = jr.call(jr.get_field(this, "map"), "getTileSets_0", [])
        let l_size = jr.as_i(jr.call(l_tile_set_list, "size_0", []))
        case jr.truth(jr.gt(l_size, jr.JInt(0))) {
            True -> {
            let l_tile_set = jr.cell(jr.JNull)
            let l_tile = jr.cell(jr.JNull)
            let l_animation = jr.cell(jr.JNull)
            let l_tile_count = jr.cell(jr.as_i(jr.JInt(0)))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_tile_set, jr.call(l_tile_set_list, "get_1", [jr.get(l_index)]))
                jr.set(l_tile_count, jr.as_i(jr.call(jr.get(l_tile_set), "getTilecount_0", [])))
                {
                    let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.get(l_tile_count)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_tile, jr.call(jr.get(l_tile_set), "getTile_1", [jr.get(l_index2)]))
                    jr.set(l_animation, jr.call(jr.get(l_tile), "getAnimation_0", []))
                    case jr.truth(jr.ne(jr.get(l_animation), jr.get_static("Animation", "NULL_ANIMATION"))) {
                        True -> {
                        jr.call(l_tile_list, "add_1", [jr.get(l_tile)])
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
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m9__setanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tile_list] = jargs
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.call(l_tile_list, "size_0", []))
            let l_animation_tile_index = jr.cell(jr.as_i(jr.JInt(0)))
            let l__c_r_e_a_t_i_n_g___a_n_i_m_a_t_i_o_n___t_i_l_e = jr.JStr("Creating AnimationTile: ")
            let l_tile = jr.cell(jr.JNull)
            let l_animation = jr.cell(jr.JNull)
            let l_all_binary_j2_m_e_tiled_layer = jr.call_inherited(this, "GDGeographicMap", "getAllBinaryTiledLayer_0", [])
            let l_tiled_layer = jr.call(l_all_binary_j2_m_e_tiled_layer, "getTiledLayer_0", [])
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_tile, jr.call(l_tile_list, "get_1", [jr.get(l_index)]))
            jr.set(l_animation_tile_index, jr.as_i(jr.call(l_tiled_layer, "createAnimatedTile_1", [jr.call(jr.get(l_tile), "getId_0", [])])))
            jr.call(jr.get_inherited(this, "GDGeographicMap", "logUtil"), "putF_3", [jr.concat(l__c_r_e_a_t_i_n_g___a_n_i_m_a_t_i_o_n___t_i_l_e, jr.get(l_animation_tile_index)), this, jr.get_field(jr.get_inherited(this, "GDGeographicMap", "commonStrings"), "PROCESS")])
            jr.set(l_animation, jr.call(jr.get(l_tile), "getAnimation_0", []))
            jr.aset(jr.get_field(this, "animationArray"), jr.get(l_index), jr.get(l_animation))
            jr.aset(jr.get_field(this, "animationTileIndexArray"), jr.get(l_index), jr.as_i(jr.get(l_animation_tile_index)))
            jr.call(l_all_binary_j2_m_e_tiled_layer, "updateCells_3", [jr.call(jr.call(jr.get_field(this, "map"), "getLayer_1", [jr.JInt(0)]), "getMapArray_0", []), jr.call(jr.call(jr.call(jr.get(l_animation), "getFrame_0", []), "get_1", [jr.JInt(0)]), "getTileid_0", []), jr.get(l_animation_tile_index)])
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m10__update(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_start_time = jr.as_j(jr.get_field(jr.call_static("GameTickTimeDelayHelperFactory", "getInstance_0", []), "startTime"))
            let l_size = jr.as_i(jr.alen(jr.get_field(this, "animationArray")))
            let l_animation = jr.cell(jr.JNull)
            let l_frame = jr.cell(jr.JNull)
            let l_tiled_layer = jr.call(jr.call_inherited(this, "GDGeographicMap", "getAllBinaryTiledLayer_0", []), "getTiledLayer_0", [])
            {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_animation, jr.aget(jr.get_field(this, "animationArray"), jr.get(l_index)))
            jr.set(l_frame, jr.call(jr.call(jr.get(l_animation), "getFrame_0", []), "get_1", [jr.aget(jr.get_field(this, "currentFrameArray"), jr.get(l_index))]))
            case jr.truth(jr.gt(jr.sub(l_start_time, jr.aget(jr.get_field(this, "startTimeFrameArray"), jr.get(l_index))), jr.call(jr.get(l_frame), "getDuration_0", []))) {
                True -> {
                jr.aset(jr.get_field(this, "startTimeFrameArray"), jr.get(l_index), jr.as_j(l_start_time))
                jr.call(l_tiled_layer, "setAnimatedTile_2", [jr.aget(jr.get_field(this, "animationTileIndexArray"), jr.get(l_index)), jr.call(jr.get(l_frame), "getTileid_0", [])])
                case jr.truth(jr.lt(jr.add(jr.aget(jr.get_field(this, "currentFrameArray"), jr.get(l_index)), jr.JInt(1)), jr.call(jr.call(jr.get(l_animation), "getFrame_0", []), "size_0", []))) {
                    True -> {
                    jr.incr(fn() { jr.aget(jr.get_field(this, "currentFrameArray"), jr.get(l_index)) }, fn(jv) { jr.aset(jr.get_field(this, "currentFrameArray"), jr.get(l_index), jv) }, 1, True)
                    Nil
                }
                    False -> {
                    jr.aset(jr.get_field(this, "currentFrameArray"), jr.get(l_index), jr.as_i(jr.JInt(0)))
                    Nil
                }
                }
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
        jr.JNull
    })
}

fn c1_m11__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_all_binary_tiled_layer = jr.call_inherited(this, "GDGeographicMap", "getAllBinaryTiledLayer_0", [])
        let l_last_height = jr.as_i(jr.call(jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []), "getLastHeight_0", []))
        let l_y = jr.as_i(jr.add(jr.neg(l_last_height), jr.call(l_all_binary_tiled_layer, "getHeight_0", [])))
        jr.call(l_all_binary_tiled_layer, "setPosition_3", [jr.JInt(0), jr.neg(l_y), jr.call(l_all_binary_tiled_layer, "getZP_0", [])])
    jr.JNull
}

fn c1_m12__getcellpositionatxy(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_all_binary_tiled_layer = jr.call_inherited(this, "GDGeographicMap", "getAllBinaryTiledLayer_0", [])
    jr.call_super("RaceTrackGeographicMap", this, "getCellPositionAtXY_2", [jr.add(l_x, jr.call(l_all_binary_tiled_layer, "getXP_0", [])), jr.add(l_y, jr.call(l_all_binary_tiled_layer, "getYP_0", []))])
}

fn c1_m13__getcellpositionatxynothrow(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_all_binary_tiled_layer = jr.call_inherited(this, "GDGeographicMap", "getAllBinaryTiledLayer_0", [])
    jr.call_super("RaceTrackGeographicMap", this, "getCellPositionAtXYNoThrow_2", [jr.add(l_x, jr.call(l_all_binary_tiled_layer, "getXP_0", [])), jr.add(l_y, jr.call(l_all_binary_tiled_layer, "getYP_0", []))])
}

fn c1_jinit6(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_tiled_layer_factory_interface, l_tile_layer, l_cell_type_id_to_geographic_map_cell_type, l_map, l_tile_set_image, l_geographic_map_cell_type_factory, l_foreground_color, l_background_color, l_debug_color, l_custom_map_generator_base_factory] = jargs
        jr.super_init("RaceTrackGeographicMap", this, [jr.new("RaceTrackInfo", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.call(l_tile_layer, "getId_0", [])]), jr.call(jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.call(l_tile_layer, "getId_0", [])]), "toString_0", []), jr.new("RaceTrackFrictionProperties", [jr.JInt(0), jr.JInt(0)]), l_foreground_color, l_background_color, jr.JInt(0), jr.JInt(0), jr.JInt(0)]), jr.new("RaceTrackData", [jr.call(jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []), "getAt_1", [jr.JInt(0)]), jr.call(l_map, "getTileWidth_0", []), jr.call(l_map, "getTileHeight_0", []), jr.div(jr.call(l_map, "getTileWidth_0", []), jr.JInt(4)), jr.div(jr.call(l_map, "getTileHeight_0", []), jr.JInt(4)), l_cell_type_id_to_geographic_map_cell_type, jr.call(l_tile_layer, "getMapArray_0", [])]), l_tiled_layer_factory_interface, jr.new("SimpleGeographicMapCellPositionFactory", []), jr.new("GeographicMapCellPositionBaseFactory", []), l_geographic_map_cell_type_factory, l_custom_map_generator_base_factory])
        c1_jfields(this)
        jr.set_field(this, "map", l_map)
        let l_tile_list = jr.new("BasicArrayListD", [])
        jr.call(this, "createAnimationTiles_1", [l_tile_list])
        let l_size = jr.as_i(jr.call(l_tile_list, "size_0", []))
        jr.set_field(this, "animationTileIndexArray", jr.new_array("I", 1, [l_size]))
        jr.set_field(this, "startTimeFrameArray", jr.new_array("J", 1, [l_size]))
        jr.set_field(this, "currentFrameArray", jr.new_array("I", 1, [l_size]))
        jr.set_field(this, "animationArray", jr.new_array("L", 1, [l_size]))
        jr.call(this, "setAnimations_1", [l_tile_list])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGeographicMap",
        "org.allbinary.game.map.GDGeographicMap",
        "RaceTrackGeographicMap",
        [],
        False,
        [#("map", jr.JNull), #("animationTileIndexArray", jr.JNull), #("startTimeFrameArray", jr.JNull), #("currentFrameArray", jr.JNull), #("animationArray", jr.JNull)],
        [],
        [
            jr.Method("getMap_0", [], False, c1_m7__getmap), 
            jr.Method("createAnimationTiles_1", ["BasicArrayList"], False, c1_m8__createanimationtiles), 
            jr.Method("setAnimations_1", ["BasicArrayList"], False, c1_m9__setanimations), 
            jr.Method("update_0", [], False, c1_m10__update), 
            jr.Method("reset_0", [], False, c1_m11__reset), 
            jr.Method("getCellPositionAtXY_2", ["int", "int"], False, c1_m12__getcellpositionatxy), 
            jr.Method("getCellPositionAtXYNoThrow_2", ["int", "int"], False, c1_m13__getcellpositionatxynothrow), 
            jr.Method("jinit_10", ["AllBinaryTiledLayerFactoryInterface", "TileLayer", "intArr", "TiledMap", "MidpImage", "GeographicMapCellTypeFactory", "BasicColor", "BasicColor", "BasicColor", "CustomMapGeneratorBaseFactory"], False, c1_jinit6)],
        c1_jfields,
        c1_jclinit,
    )
}

