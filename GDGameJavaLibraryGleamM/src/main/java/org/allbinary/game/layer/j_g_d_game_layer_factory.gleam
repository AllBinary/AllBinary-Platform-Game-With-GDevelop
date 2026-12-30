// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameLayerFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m13__create(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layout_index, l_name, l_gd_object, l_scale_x, l_scale_y, l_collidable_behavior] = jargs
    let l_layout_index = jr.as_i(l_layout_index)
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
        case jr.truth(jr.not(jr.call(l_name, "startsWith_1", [jr.get_field(l_gd_object, "name")]))) {
            True -> {
            let l_animation_name = case jr.truth(jr.gt(jr.alen(jr.get_field(this, "animationInterfaceFactoryInterfaceArray")), jr.JInt(0))) { True -> jr.call(jr.aget(jr.get_field(this, "animationInterfaceFactoryInterfaceArray"), jr.JInt(0)), "toString_0", []) False -> jr.JStr("empty") }
            jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [l_name]), "append_1", [jr.JStr(" GDObject name: ")]), "append_1", [jr.get_field(l_gd_object, "name")]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray size: ")]), "appendint_1", [jr.alen(jr.get_field(this, "animationInterfaceFactoryInterfaceArray"))]), "append_1", [jr.JStr(" animationInterfaceFactoryInterfaceArray[0]: ")]), "append_1", [l_animation_name]), "toString_0", []), this, jr.JStr("create"), jr.new("Exception", [])])
            Nil
        }
            False -> Nil
        }
        let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"), jr.to_i(jr.mul(jr.call(jr.get_field(this, "layerInfo"), "getWidth_0", []), l_scale_x)), jr.to_i(jr.mul(jr.call(jr.get_field(this, "layerInfo"), "getHeight_0", []), l_scale_y))])
        jr.call(l_gd_object, "updateScale_2", [l_scale_x, l_scale_y])
        let l_game_layer = jr.new("GDGameLayer", [jr.call(jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), "getInstance_1", [jr.JInt(0)]), jr.get_field(this, "gameLayerList"), jr.get_field(this, "gameLayerDestroyedList"), jr.get_field(this, "behaviorList"), jr.new("VelocityProperties", [jr.JInt(9600), jr.JInt(9600)]), jr.get_static("RemoteInfo", "REMOTE_INFO"), jr.get_field(this, "groupInterface"), l_name, jr.get_field(this, "animationInterfaceFactoryInterfaceArray"), jr.get_field(this, "proceduralAnimationInterfaceFactoryInterfaceArray"), l_rectangle, jr.get_field(this, "rectangleArrayOfArrays"), jr.call_static("ViewPosition", "getInstanceD_0", []), l_gd_object, jr.call(jr.get_field(this, "animationBehaviorFactory"), "create_0", []), jr.get_field(this, "resetAnimationBehavior")])
    l_game_layer
}

fn c1_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, l_animation_behavior_factory, l_reset_animation_behavior] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        jr.set_field(this, "groupInterface", l_group_interface)
        jr.set_field(this, "behaviorList", l_behavior_list)
        jr.set_field(this, "animationInterfaceFactoryInterfaceArray", l_animation_interface_factory_interface_array)
        jr.set_field(this, "proceduralAnimationInterfaceFactoryInterfaceArray", l_procedural_animation_interface_factory_interface_array)
        jr.set_field(this, "layerInfo", l_layer_info)
        jr.set_field(this, "rectangleArrayOfArrays", l_rectangle_array_of_arrays)
        jr.set_field(this, "animationBehaviorFactory", l_animation_behavior_factory)
        jr.set_field(this, "gameLayerList", l_game_layer_list)
        jr.set_field(this, "gameLayerDestroyedList", l_game_layer_destroyed_list)
        jr.set_field(this, "resetAnimationBehavior", l_reset_animation_behavior)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameLayerFactory",
        "org.allbinary.game.layer.GDGameLayerFactory",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("behaviorList", jr.JNull), #("groupInterface", jr.JNull), #("animationInterfaceFactoryInterfaceArray", jr.JNull), #("proceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("layerInfo", jr.JNull), #("rectangleArrayOfArrays", jr.JNull), #("animationBehaviorFactory", jr.JNull), #("gameLayerList", jr.JNull), #("gameLayerDestroyedList", jr.JNull), #("resetAnimationBehavior", jr.JBool(False))],
        [],
        [
            jr.Method("create_6", ["int", "String", "GDObject", "float", "float", "GDConditionWithGroupActions"], False, c1_m13__create), 
            jr.Method("jinit_10", ["BasicArrayList", "BasicArrayList", "GameGroupArr", "BasicArrayList", "AnimationInterfaceFactoryInterfaceArr", "BasicAnimationInterfaceFactoryInterfaceArr", "GameRectangle", "GameRectangleArrArr", "GDAnimationBehaviorBaseFactory", "boolean"], False, c1_jinit12)],
        c1_jfields,
        c1_jclinit,
    )
}

