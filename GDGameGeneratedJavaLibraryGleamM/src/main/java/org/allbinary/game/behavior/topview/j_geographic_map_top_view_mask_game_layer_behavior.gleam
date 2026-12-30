// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GeographicMapTopViewMaskGameLayerBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "gravityUtil", jr.call_static("GravityUtil", "getInstance_0", []))
    jr.set_field(this, "geographicMapBehavior", jr.new("MultiGeographicMapBehavior", []))
    jr.set_field(this, "unsafeGeographicMapCellPositionList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "unsafePossibleGeographicMapCellPositionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__gravity(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_velocity_properties, l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position] = jargs
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            case jr.truth(jr.not(l_has_solid_block)) {
                True -> {
                jr.call(jr.get_field(this, "gravityUtil"), "process_2", [l_velocity_properties, jr.get_field(jr.get_field(this, "gravityUtil"), "GAME_GRAVITY_VELOCITY")])
                jr.call(l_velocity_properties, "limitXYToForwardAndReverseMaxVelocity_0", [])
                jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "gravity_0", [])
                Nil
            }
                False -> {
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m9__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_position_list, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        let l_custom_game_layer = l_layer
        let l_frame = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
        let l_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame)
        let l_mask_point = jr.call(l_mask_rectangle, "getPoint_0", [])
        let l_view_position = jr.call(l_custom_game_layer, "getViewPosition_0", [])
        let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
        let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
        let l_x_cell_position = jr.as_i(jr.add(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.neg(l_x)))
        let l_y_cell_position = jr.as_i(jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.neg(l_y)))
        let l_x2_cell_position = jr.as_i(jr.add(jr.add(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.neg(l_x)), jr.call(l_mask_rectangle, "getWidth_0", [])))
        let l_y2_cell_position = jr.as_i(jr.add(jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.neg(l_y)), jr.call(l_mask_rectangle, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtNoThrow_5", [l_x_cell_position, l_y_cell_position, l_x2_cell_position, l_y2_cell_position, l_geographic_map_cell_position_list])
}

fn c1_m10__getleftposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_layer] = jargs
        let l_custom_game_layer = l_layer
        let l_frame = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
        let l_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame)
        let l_mask_point = jr.call(l_mask_rectangle, "getPoint_0", [])
        let l_view_position = jr.call(l_custom_game_layer, "getViewPosition_0", [])
        let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
        let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
        let l_x_cell_position = jr.as_i(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])))
        let l_y_cell_position = jr.as_i(jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.call(l_mask_rectangle, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtXYNoThrow_2", [l_x_cell_position, l_y_cell_position])
}

fn c1_m11__getrightposition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_layer] = jargs
        let l_custom_game_layer = l_layer
        let l_frame = jr.as_i(jr.call(jr.call(l_custom_game_layer, "getIndexedAnimationInterface_0", []), "getFrame_0", []))
        let l_mask_rectangle = jr.aget(jr.aget(jr.get_field(l_custom_game_layer, "rectangleArrayOfArrays"), jr.get_field(jr.get_field(l_custom_game_layer, "gdObject"), "animation")), l_frame)
        let l_mask_point = jr.call(l_mask_rectangle, "getPoint_0", [])
        let l_view_position = jr.call(l_custom_game_layer, "getViewPosition_0", [])
        let l_view_x = jr.as_i(jr.call(l_view_position, "getX_0", []))
        let l_view_y = jr.as_i(jr.call(l_view_position, "getY_0", []))
        let l_x_cell_position = jr.as_i(jr.add(jr.add(l_view_x, jr.call(l_mask_point, "getX_0", [])), jr.call(l_mask_rectangle, "getWidth_0", [])))
        let l_y_cell_position = jr.as_i(jr.add(jr.add(l_view_y, jr.call(l_mask_point, "getY_0", [])), jr.call(l_mask_rectangle, "getHeight_0", [])))
    jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getCellPositionAtXYNoThrow_2", [l_x_cell_position, l_y_cell_position])
}

fn c1_m12__getgeographicmapcellpositionifnotsolidblockoroffmaplocation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_geographic_map_cell_position_list = jr.get_field(this, "unsafeGeographicMapCellPositionList")
            jr.call(this, "get_5", [l_geographic_map_interface_array, l_geographic_map_cell_position_list, l_layer, l_x, l_y])
            let l_geographic_map_cell_position = jr.call(this, "getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position_list, l_velocity_properties, l_layer])
            case jr.truth(jr.eq(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
            Nil
        }
            False -> {
            Nil
        }
        }
            jr.ret(l_geographic_map_cell_position)
        jr.JNull
    })
}

fn c1_m13__getgeographicmapcellpositionfromlistifnotsolidblockoroffmap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position_list, l_velocity_properties, l_layer] = jargs
    jr.method(fn() {
            jr.call(jr.get_field(this, "unsafePossibleGeographicMapCellPositionList"), "clear_0", [])
            case jr.truth(jr.gt(jr.call(l_geographic_map_cell_position_list, "size_0", []), jr.JInt(0))) {
            True -> {
            let l_size = jr.as_i(jr.call(l_geographic_map_cell_position_list, "size_0", []))
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                let l_possible_step_geographic_map_cell_position = jr.call(l_geographic_map_cell_position_list, "get_1", [jr.get(l_index)])
                let l_tiled_layer = jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getAllBinaryTiledLayer_0", [])
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.call(l_possible_step_geographic_map_cell_position, "getColumn_0", []), jr.JInt(0))) { True -> jr.gt(jr.call(l_possible_step_geographic_map_cell_position, "getRow_0", []), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_possible_step_geographic_map_cell_position, "getColumn_0", []), jr.call(l_tiled_layer, "getColumns_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_possible_step_geographic_map_cell_position, "getRow_0", []), jr.call(l_tiled_layer, "getRows_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
                    let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
                    let l_has_off_map = jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "isOffMap_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
                    case jr.truth(case jr.truth(l_has_solid_block) { True -> jr.JBool(True) False -> l_has_off_map }) {
                        True -> {
                        jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
                        Nil
                    }
                        False -> {
                        jr.call(jr.get_field(this, "unsafePossibleGeographicMapCellPositionList"), "add_1", [l_possible_step_geographic_map_cell_position])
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
            case jr.truth(jr.gt(jr.call(jr.get_field(this, "unsafePossibleGeographicMapCellPositionList"), "size_0", []), jr.JInt(0))) {
                True -> {
                jr.ret(jr.call(jr.get_field(this, "unsafePossibleGeographicMapCellPositionList"), "get_1", [jr.JInt(0)]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            Nil
        }
        }
            jr.ret(jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))
        jr.JNull
    })
}

fn c1_m14__moveandland(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_top_view_character_interface = l_layer
            jr.call(l_top_view_character_interface, "terrainMove_4", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_x, l_y])
            Nil
        }
            False -> {
            Nil
        }
        }
    jr.JNull
}

fn c1_m15__move(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    jr.method(fn() {
            let l_geographic_map_cell_position = jr.call(this, "getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer, l_x, l_y])
            jr.call(this, "moveAndLand_7", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_geographic_map_cell_position, l_velocity_properties, l_layer, l_x, l_y])
            case jr.truth(jr.eq(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            jr.ret(jr.JBool(False))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(True))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m16__left(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
        let l_geographic_map_cell_position = jr.call(this, "getLeftPosition_2", [l_geographic_map_interface_array, l_layer])
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_possible_step_geographic_map_cell_position = jr.call(jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getGeographicMapCellPositionFactory_0", []), "getAt_2", [jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))])
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            let l_top_view_character_interface = l_layer
            case jr.truth(l_has_solid_block) {
                True -> {
                case jr.truth(jr.get_field(this, "autoStepBlocks")) {
                    True -> {
                    jr.call(l_top_view_character_interface, "leftp_0", [])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call(l_top_view_character_interface, "leftp_0", [])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m17__right(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_velocity_properties, l_layer] = jargs
        let l_geographic_map_cell_position = jr.call(this, "getRightPosition_2", [l_geographic_map_interface_array, l_layer])
        case jr.truth(jr.ne(l_geographic_map_cell_position, jr.get_static("SimpleGeographicMapCellPositionFactory", "NULL_GEOGRAPHIC_MAP_CELL_POSITION"))) {
            True -> {
            let l_possible_step_geographic_map_cell_position = jr.call(jr.call(jr.aget(l_geographic_map_interface_array, jr.JInt(0)), "getGeographicMapCellPositionFactory_0", []), "getAt_2", [jr.call(l_geographic_map_cell_position, "getColumn_0", []), jr.sub(jr.call(l_geographic_map_cell_position, "getRow_0", []), jr.JInt(1))])
            jr.call(jr.get_field(this, "geographicMapBehavior"), "getCellTypeAt_3", [l_geographic_map_interface_array, l_geographic_map_cell_type_array, l_possible_step_geographic_map_cell_position])
            let l_has_solid_block = jr.call_inherited(this, "GeographicMapTopViewMaskGameLayerBehavior", "hasSolidBlock_2", [l_geographic_map_interface_array, l_geographic_map_cell_type_array])
            let l_top_view_character_interface = l_layer
            case jr.truth(l_has_solid_block) {
                True -> {
                case jr.truth(jr.get_field(this, "autoStepBlocks")) {
                    True -> {
                    jr.call(l_top_view_character_interface, "rightp_0", [])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(l_velocity_properties, "getVelocityXBasicDecimalP_0", []), "setint_1", [jr.JInt(0)])
                    Nil
                }
                }
                Nil
            }
                False -> {
                jr.call(l_top_view_character_interface, "rightp_0", [])
                Nil
            }
            }
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_max_gravity_action_index, l_auto_step_blocks, l_offset_y] = jargs
    let l_max_gravity_action_index = jr.as_i(l_max_gravity_action_index)
    let l_offset_y = jr.as_i(l_offset_y)
        jr.super_init("GeographicMapTopViewLayerBehavior", this, [l_max_gravity_action_index])
        c1_jfields(this)
        jr.set_field(this, "autoStepBlocks", l_auto_step_blocks)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GeographicMapTopViewMaskGameLayerBehavior",
        "org.allbinary.game.behavior.topview.GeographicMapTopViewMaskGameLayerBehavior",
        "GeographicMapTopViewLayerBehavior",
        [],
        False,
        [#("logUtil", jr.JNull), #("gravityUtil", jr.JNull), #("geographicMapBehavior", jr.JNull), #("unsafeGeographicMapCellPositionList", jr.JNull), #("unsafePossibleGeographicMapCellPositionList", jr.JNull), #("autoStepBlocks", jr.JBool(False))],
        [],
        [
            jr.Method("gravity_4", ["VelocityProperties", "BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition"], False, c1_m8__gravity), 
            jr.Method("get_5", ["BasicGeographicMapArr", "BasicArrayList", "AllBinaryLayer", "int", "int"], False, c1_m9__get), 
            jr.Method("getLeftPosition_2", ["BasicGeographicMapArr", "AllBinaryLayer"], False, c1_m10__getleftposition), 
            jr.Method("getRightPosition_2", ["BasicGeographicMapArr", "AllBinaryLayer"], False, c1_m11__getrightposition), 
            jr.Method("getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m12__getgeographicmapcellpositionifnotsolidblockoroffmaplocation), 
            jr.Method("getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap_5", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "BasicArrayList", "VelocityProperties", "AllBinaryLayer"], False, c1_m13__getgeographicmapcellpositionfromlistifnotsolidblockoroffmap), 
            jr.Method("moveAndLand_7", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "GeographicMapCellPosition", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m14__moveandland), 
            jr.Method("move_6", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer", "int", "int"], False, c1_m15__move), 
            jr.Method("left_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m16__left), 
            jr.Method("right_4", ["BasicGeographicMapArr", "GeographicMapCellTypeArr", "VelocityProperties", "AllBinaryLayer"], False, c1_m17__right), 
            jr.Method("jinit_3", ["int", "boolean", "int"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

