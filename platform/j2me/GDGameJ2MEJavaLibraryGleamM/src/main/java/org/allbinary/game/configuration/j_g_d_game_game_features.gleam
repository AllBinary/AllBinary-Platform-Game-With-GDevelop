// Generated Code Do Not Modify
// package org.allbinary.game.configuration
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameGameFeatures

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "GRAPHICS_OPTIONS", jr.JStr("Graphics Options"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
        let l_sensor_feature_factory = jr.call_static("SensorFeatureFactory", "getInstance_0", [])
        let l_game_feature_factory = jr.call_static("GameFeatureFactory", "getInstance_0", [])
        let l_game_configuration_singleton = jr.call_static("GameConfigurationSingleton", "getInstance_0", [])
        let l_game_configuration_central = jr.call_static("GameConfigurationCentral", "getInstance_0", [])
        jr.call(l_game_configuration_singleton, "add_1", [jr.get_field(l_game_configuration_central, "VIBRATION")])
        jr.call(l_game_configuration_singleton, "add_1", [jr.get_field(l_game_configuration_central, "ORIENTATION")])
        jr.call(l_game_configuration_singleton, "add_1", [jr.get_field(l_game_configuration_central, "SPEED")])
        let l_multiple_list = jr.new("BasicArrayListD", [])
        jr.call(l_multiple_list, "add_1", [jr.get_field(l_game_feature_factory, "SOUND")])
        jr.call(l_multiple_list, "add_1", [jr.get_field(l_game_feature_factory, "SCREEN_SHAKE")])
        jr.call(jr.call_static("GameFeatureChoiceGroups", "getMultipleInstance_0", []), "add_2", [jr.get_field(this, "GRAPHICS_OPTIONS"), l_multiple_list])
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameGameFeatures",
        "org.allbinary.game.configuration.GDGameGameFeatures",
        "Object",
        ["InitInterface"],
        False,
        [#("GRAPHICS_OPTIONS", jr.JNull)],
        [],
        [
            jr.Method("init_0", [], False, c1_m3__init), 
            jr.Method("jinit_0", [], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

