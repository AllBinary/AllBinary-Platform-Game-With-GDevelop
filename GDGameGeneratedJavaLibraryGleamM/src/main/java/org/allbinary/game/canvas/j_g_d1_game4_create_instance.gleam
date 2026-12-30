// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1Game4CreateInstance

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "commonStrings", jr.call_static("CommonStrings", "getInstance_0", []))
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "gdObjectsFactory", jr.call_static("GD1GDObjectsFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1Game4CreateInstance", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1Game4CreateInstance", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1Game4CreateInstance", "instance", jr.new("GD1Game4CreateInstance", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1Game4CreateInstance", "instance")
}

fn c1_m13__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_resources, l_resources] = jargs
        jr.try_catch(fn() {
            let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
            let l_scale_layout = jr.as_i(jr.JInt(1))
            let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
            let l_base_layer_scale = jr.as_f(l_scale)
            let l_ab_to_g_b_util = jr.call_static("ABToGBUtil", "getInstance_0", [])
            let l_all_binary_game_layer_manager = jr.get_field(l_ab_to_g_b_util, "allBinaryGameLayerManager")
            case jr.truth(jr.JBool(True)) {
                True -> {
                let l_width = jr.as_i(jr.to_i(jr.call(jr.get_field(l_image_resources, "Instruction1bRectangle"), "getWidth_0", [])))
                let l_height = jr.as_i(jr.call(jr.get_field(l_image_resources, "Instruction1bRectangle"), "getHeight_0", []))
                let l_custom_scale = jr.as_f(jr.JFloat(1.0))
                let l_temp_x = jr.as_f(jr.mul(jr.JFloat(379.0), l_base_layer_scale))
                let l_temp_y = jr.as_f(jr.mul(jr.JFloat(237.0), l_base_layer_scale))
                let l__instruction1b_x = jr.as_i(jr.to_i(l_temp_x))
                let l__instruction1b_y = jr.as_i(jr.to_i(l_temp_y))
                case jr.truth(jr.eq(jr.get_field(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "objectArray"), jr.get_field(jr.get_field(this, "nullUtil"), "NULL_OBJECT_ARRAY"))) {
                    True -> {
                    jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "ensureCapacity_1", [jr.JInt(1)])
                    Nil
                }
                    False -> Nil
                }
                let l__instruction1b = jr.call(jr.get_field(jr.get_field(this, "gdObjectsFactory"), "Instruction1bGDObjectFactory"), "get_3", [l_width, l_height, jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1B_OBJECT_NAME")])
                jr.call(l__instruction1b, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l__instruction1b_x, l__instruction1b_y, jr.JInt(205)])
                jr.set_field(l__instruction1b, "customScale", jr.as_f(l_custom_scale))
                let l_index = jr.as_i(jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "size_0", []))
                let l_string_builder = jr.new("StringMaker", [])
                let l__instruction1b_g_d_game_layer = jr.call(jr.get_field(l_resources, "Instruction1bGDGameLayerFactory"), "create_6", [jr.JInt(1), jr.call(jr.call(jr.call(jr.call(l_string_builder, "append_1", [jr.get_field(jr.get_field(this, "globals"), "INSTRUCTION1B_OBJECT_NAME")]), "append_1", [jr.get_field(jr.call_static("CommonSeps", "getInstance_0", []), "UNDERSCORE")]), "appendint_1", [l_index]), "toString_0", []), l__instruction1b, l_scale, l_scale, jr.get_static("GDConditionWithGroupActions", "NULL_GD_CONDITION_WITH_GROUP_ACTIONS")])
                jr.call(l__instruction1b_g_d_game_layer, "setAllBinaryGameLayerManager_1", [l_all_binary_game_layer_manager])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), "add_1", [l__instruction1b_g_d_game_layer])
                jr.call(jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDInstanceGDGameLayerList"), "add_1", [l__instruction1b_g_d_game_layer])
                jr.call(l__instruction1b_g_d_game_layer, "updateGDObject_1", [jr.get_field(jr.get_field(jr.get_field(this, "gdUtil"), "globalsGameTickTimeDelayHelper"), "timeDelta")])
                jr.call(l_all_binary_game_layer_manager, "insert_1", [l__instruction1b_g_d_game_layer])
                Nil
            }
                False -> Nil
            }
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.get_field(jr.get_field(this, "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_field(this, "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    jr.JNull
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1Game4CreateInstance",
        "org.allbinary.game.canvas.GD1Game4CreateInstance",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("commonStrings", jr.JNull), #("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("globals", jr.JNull), #("gdObjectsFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("init_2", ["GD1SpecialAnimationImageResources", "GD1SpecialAnimationGDResources"], False, c1_m13__init), 
            jr.Method("jinit_0", [], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}


