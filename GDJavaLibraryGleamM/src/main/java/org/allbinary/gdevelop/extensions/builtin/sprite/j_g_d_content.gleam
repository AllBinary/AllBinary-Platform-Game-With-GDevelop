// Generated Code Do Not Modify
// package org.allbinary.gdevelop.extensions.builtin.sprite
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDContent

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "directionList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit10(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "tilemapJsonFile", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "TILEMAP_JSON_FILE")]))
        jr.set_field(this, "tilesetJsonFile", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "TILESET_JSON_FILE")]))
        jr.set_field(this, "tilemapAtlasImage", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "TILEMAP_ATLAS_IMAGE")]))
        jr.set_field(this, "displayMode", jr.call(l_json_object, "getString_1", [jr.get_field(l_project_strings, "DISPLAY_MODE")]))
        jr.set_field(this, "layerIndex", jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_project_strings, "LAYER_INDEX")])))
        let l_level_index = jr.cell(jr.as_i(jr.JInt(0)))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_project_strings, "LEVEL_INDEX")])) {
            True -> {
            jr.set(l_level_index, jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_project_strings, "LEVEL_INDEX")])))
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "levelIndex", jr.as_i(jr.get(l_level_index)))
        jr.set_field(this, "animationSpeedScale", jr.call_static("Double", "valueOf_1", [jr.call(l_json_object, "getDouble_1", [jr.get_field(l_project_strings, "ANIMATION_SPEED_SCALE")])]))
        jr.set_field(this, "animationFps", jr.call_static("Double", "valueOf_1", [jr.call(l_json_object, "getDouble_1", [jr.get_field(l_project_strings, "ANIMATION_FPS")])]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDContent",
        "org.allbinary.gdevelop.extensions.builtin.sprite.GDContent",
        "Object",
        [],
        False,
        [#("tilemapJsonFile", jr.JNull), #("tilesetJsonFile", jr.JNull), #("tilemapAtlasImage", jr.JNull), #("displayMode", jr.JNull), #("layerIndex", jr.JInt(0)), #("levelIndex", jr.JInt(0)), #("animationSpeedScale", jr.JNull), #("animationFps", jr.JNull), #("directionList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit10)],
        c1_jfields,
        c1_jclinit,
    )
}

