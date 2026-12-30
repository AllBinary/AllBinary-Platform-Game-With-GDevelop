// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDFlagLayerInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "index", jr.as_i(jr.JInt(0)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDFlagLayerInterfaceFactory", "instance", jr.new("GDFlagLayerInterfaceFactory", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDFlagLayerInterfaceFactory", "instance")
}

fn c1_m7__getnextinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_hashtable, l_x, l_y, l_z] = jargs
    let l_x = jr.as_i(l_x)
    let l_y = jr.as_i(l_y)
    let l_z = jr.as_i(l_z)
        let l_game_layer_list = jr.new("BasicArrayListD", [])
        let l_game_layer_destroyed_list = jr.new("BasicArrayListD", [])
        let l_behavior_list = jr.new("BasicArrayListD", [])
        let l_group_interface = jr.array_of("L", [])
        let l_animation_interface_factory_interface_array = jr.array_of("L", [jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", [])])
        let l_procedural_animation_interface_factory_interface_array = jr.array_of("L", [jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", [])])
        let l_layer_info = jr.get_static("RectangleFactory", "SINGLETON")
        let l_rectangle_array_of_arrays = jr.get_static("RectangleFactory", "ARRAY_OF_ARRAYS")
        let l_game_layer_factory = jr.new("GDGameLayerFactory", [l_game_layer_list, l_game_layer_destroyed_list, l_group_interface, l_behavior_list, l_animation_interface_factory_interface_array, l_procedural_animation_interface_factory_interface_array, l_layer_info, l_rectangle_array_of_arrays, jr.call_static("GDRotationBehaviorFactory", "getInstance_0", []), jr.JBool(False)])
        let l_gd_object = jr.new("GDObject", [jr.JInt(0), jr.JInt(0), jr.get_static("GDFlagLayerInterfaceFactory", "NAME"), jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING")])
        jr.call(l_gd_object, "set_4", [jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"), l_x, l_y, l_z])
        let l_layer = jr.call(l_game_layer_factory, "create_6", [jr.JInt(-1), jr.get_static("GDFlagLayerInterfaceFactory", "NAME"), l_gd_object, jr.JFloat(0.0), jr.JFloat(0.0), jr.new("GDConditionWithGroupActions", [])])
        jr.call(l_layer, "setAllBinaryGameLayerManager_1", [jr.call(l_hashtable, "get_1", [jr.get_static("AllBinaryGameLayerManager", "ID")])])
    l_layer
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDFlagLayerInterfaceFactory",
        "org.allbinary.game.layer.GDFlagLayerInterfaceFactory",
        "Object",
        ["LayerInterfaceFactoryInterface"],
        False,
        [#("logUtil", jr.JNull), #("index", jr.JInt(0))],
        [#("instance", jr.JNull), #("NAME", jr.JStr("GDFlagLayerInterfaceFactory"))],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("getNextInstance_4", ["ABHashtable", "int", "int", "int"], False, c1_m7__getnextinstance), 
            jr.Method("jinit_0", [], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

