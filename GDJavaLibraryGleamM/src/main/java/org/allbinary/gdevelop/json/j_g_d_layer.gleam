// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDLayer

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "cameraList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "effectsList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_name = jr.cell(jr.JNull)
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "NAME")])) {
            True -> {
            jr.set(l_name, jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
            Nil
        }
            False -> {
            jr.set(l_name, jr.call_static("Integer", "toHexString_1", [jr.call_inherited(this, "GDLayer", "hashCode_0", [])]))
            Nil
        }
        }
        jr.set_field(this, "name", jr.get(l_name))
        let l_is_visible = jr.cell(jr.JBool(False))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "VISIBILITY")])) {
            True -> {
            jr.set(l_is_visible, jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "VISIBILITY")]))
            Nil
        }
            False -> {
            jr.set(l_is_visible, jr.JBool(False))
            Nil
        }
        }
        jr.set_field(this, "isVisible", jr.get(l_is_visible))
        let l_is_lighting_layer = jr.cell(jr.JBool(False))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "IS_LIGHTING_LAYER")])) {
            True -> {
            jr.set(l_is_lighting_layer, jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "IS_LIGHTING_LAYER")]))
            Nil
        }
            False -> {
            jr.set(l_is_lighting_layer, jr.JBool(False))
            Nil
        }
        }
        jr.set_field(this, "isLightingLayer", jr.get(l_is_lighting_layer))
        let l_follow_base_layer_camera = jr.cell(jr.JBool(False))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "FOLLOW_BASE_LAYER_CAMERA")])) {
            True -> {
            jr.set(l_follow_base_layer_camera, jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "FOLLOW_BASE_LAYER_CAMERA")]))
            Nil
        }
            False -> {
            jr.set(l_follow_base_layer_camera, jr.JBool(False))
            Nil
        }
        }
        jr.set_field(this, "followBaseLayerCamera", jr.get(l_follow_base_layer_camera))
        let l_ambient_light_basic_color = jr.cell(jr.JNull)
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "AMBIENT_LIGHT_COLOR_R")])) {
            True -> {
            jr.set(l_ambient_light_basic_color, jr.call(jr.call_static("BasicColorFactory", "getInstance_0", []), "createInstanceARGB_5", [jr.get_field(jr.call_static("BasicColorUtil", "getInstance_0", []), "ALPHA"), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "AMBIENT_LIGHT_COLOR_R")]), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "AMBIENT_LIGHT_COLOR_G")]), jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "AMBIENT_LIGHT_COLOR_B")]), jr.get_field(this, "name")]))
            Nil
        }
            False -> {
            jr.set(l_ambient_light_basic_color, jr.get_field(jr.call_static("BasicColorFactory", "getInstance_0", []), "BLACK"))
            Nil
        }
        }
        jr.set_field(this, "ambientLightBasicColor", jr.get(l_ambient_light_basic_color))
        case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "CAMERAS")])) {
            True -> {
            let l_cameras_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "CAMERAS")])
            let l_size = jr.as_i(jr.call(l_cameras_j_s_o_n_array, "length_0", []))
            let l_next_j_s_o_n_object = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_next_j_s_o_n_object, jr.call(l_cameras_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
                jr.call(jr.get_field(this, "cameraList"), "add_1", [jr.new("GDLayer", [jr.get(l_next_j_s_o_n_object)])])
                Nil
            })
                Nil
            }
            Nil
        }
            False -> Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDLayer",
        "org.allbinary.gdevelop.json.GDLayer",
        "Object",
        [],
        False,
        [#("name", jr.JNull), #("isVisible", jr.JBool(False)), #("isLightingLayer", jr.JBool(False)), #("followBaseLayerCamera", jr.JBool(False)), #("ambientLightBasicColor", jr.JNull), #("cameraList", jr.JNull), #("effectsList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

