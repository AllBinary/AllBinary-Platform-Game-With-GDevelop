// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDCustomGameLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_index, l_name, l_gd_object, l_scale_x, l_scale_y, l_collidable_behavior] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        case jr.truth(jr.not(jr.call(l_name, "startsWith_1", [jr.get_field(l_gd_object, "name")]))) {
            True -> {
            let l_string_util = jr.call_static("StringUtil", "getInstance_0", [])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [l_name]), "append_1", [jr.JStr(" 0GDObject name: ")]), "append_1", [jr.get_field(l_gd_object, "name")]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray size: ")]), "appendint_1", [jr.alen(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"))]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray[0]: ")]), "append_1", [jr.call(l_string_util, "toString_1", [jr.aget(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))])]), "toString_0", []), this, jr.JStr("create"), jr.new("Exception", [])])
            Nil
        }
            False -> Nil
        }
        let l_gd_object_width = jr.as_i(jr.call(l_gd_object, "Width_1", [jr.JNull]))
        let l_gd_object_height = jr.as_i(jr.call(l_gd_object, "Height_1", [jr.JNull]))
        case jr.truth(case jr.truth(case jr.truth(jr.ne(l_gd_object_width, jr.JInt(0))) { True -> jr.ne(l_gd_object_height, jr.JInt(0)) False -> jr.JBool(False) }) { True -> case jr.truth(jr.ne(jr.get_field(this, "width"), l_gd_object_width)) { True -> jr.JBool(True) False -> jr.ne(jr.get_field(this, "height"), l_gd_object_height) } False -> jr.JBool(False) }) {
            True -> {
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setWidth_1", [l_gd_object_width])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setHeight_1", [l_gd_object_height])
            Nil
        }
            False -> {
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setWidth_1", [jr.get_field(this, "width")])
            jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "setHeight_1", [jr.get_field(this, "height")])
            Nil
        }
        }
        let l_rectangle = jr.call(this, "init_3", [l_gd_object, l_scale_x, l_scale_y])
        let l_game_layer = jr.new("GDCustomGameLayer", [l_layout_index, jr.call(jr.get_field(this, "primitiveDrawingAnimationFactory"), "getInstance_1", [jr.JInt(0)]), jr.get_inherited(this, "GDCustomGameLayerFactory", "gameLayerList"), jr.get_inherited(this, "GDCustomGameLayerFactory", "gameLayerDestroyedList"), jr.get_inherited(this, "GDCustomGameLayerFactory", "behaviorList"), jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.get_inherited(this, "GDCustomGameLayerFactory", "groupInterface"), l_name, jr.get_inherited(this, "GDCustomGameLayerFactory", "animationInterfaceFactoryInterfaceArray"), jr.get_inherited(this, "GDCustomGameLayerFactory", "proceduralAnimationInterfaceFactoryInterfaceArray"), l_rectangle, jr.get_inherited(this, "GDCustomGameLayerFactory", "rectangleArrayOfArrays"), l_gd_object, jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "animationBehaviorFactory"), "create_0", []), jr.get_inherited(this, "GDCustomGameLayerFactory", "resetAnimationBehavior")])
        case jr.truth(jr.call(l_game_layer, "hasCollisionMask_0", [])) {
            True -> {
            jr.call(l_game_layer, "setCollidableInferface_1", [jr.new("GDCustomMaskCollidableBehavior", [l_collidable_behavior, jr.JBool(True)])])
            Nil
        }
            False -> {
            jr.call(l_game_layer, "setCollidableInferface_1", [jr.new("GDCustomCollidableBehavior", [l_collidable_behavior, jr.JBool(True)])])
            Nil
        }
        }
    l_game_layer
}

fn c1_m6__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        jr.call(l_gd_object, "updateScale_2", [l_scale_x, l_scale_y])
        let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"), jr.to_i(jr.mul(jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "getWidth_0", []), l_scale_x)), jr.to_i(jr.mul(jr.call(jr.get_inherited(this, "GDCustomGameLayerFactory", "layerInfo"), "getHeight_0", []), l_scale_y))])
    l_rectangle
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_primitive_drawing_animation_factory, l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_animation_behavior_factory] = jargs
        jr.super_init("GDGameLayerFactory", this, [l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_animation_behavior_factory, jr.JBool(True)])
        c1_jfields(this)
        jr.set_field(this, "primitiveDrawingAnimationFactory", l_primitive_drawing_animation_factory)
        jr.set_field(this, "width", jr.as_i(jr.call(l_layer_info, "getWidth_0", [])))
        jr.set_field(this, "height", jr.as_i(jr.call(l_layer_info, "getHeight_0", [])))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCustomGameLayerFactory",
        "org.allbinary.game.layer.GDCustomGameLayerFactory",
        "GDGameLayerFactory",
        [],
        False,
        [#("primitiveDrawingAnimationFactory", jr.JNull), #("width", jr.JInt(0)), #("height", jr.JInt(0))],
        [],
        [
            jr.Method("create_6", ["int", "String", "GDObject", "float", "float", "GDConditionWithGroupActions"], False, c1_m5__create), 
            jr.Method("init_3", ["GDObject", "float", "float"], False, c1_m6__init), 
            jr.Method("jinit_10", ["AnimationInterfaceFactoryInterface", "BasicArrayList", "BasicArrayList", "GameGroupArr", "BasicArrayList", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "GameRectangle", "GameRectangleArrArr", "GDAnimationBehaviorBaseFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}


