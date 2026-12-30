// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDProject

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.set_field(this, "LOAD", jr.JStr("load"))
    jr.set_field(this, "OBJECTS", jr.JStr("GDObjects: "))
    jr.set_field(this, "VARIABLES", jr.JStr("GDVariables: "))
    jr.set_field(this, "LAYOUTS", jr.JStr("GDLayouts: "))
    jr.set_field(this, "EXTERNAL_LAYOUT", jr.JStr("GDExternalLayouts: "))
    jr.set_field(this, "gdIde", jr.new("GDIde", []))
    jr.set_field(this, "packageName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "name", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "version", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "gameResolutionSize", jr.get_static("RectangleFactory", "SINGLETON"))
    jr.set_field(this, "scaleMode", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "sizeOnStartupMode", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "projectUuid", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "resourcesManager", jr.get_static("GDResourcesManager", "NULL_GDRESOURCEMANAGER"))
    jr.set_field(this, "objectList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "variableList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "layoutList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "externalLayoutList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m24__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_as_configuration] = jargs
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.call(jr.get_field(this, "gdIde"), "load_1", [l_game_as_configuration])
        let l_properties = jr.call(l_game_as_configuration, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "PROPERTIES")])
        jr.set_field(this, "packageName", jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "PACKAGE_NAME")]))
        jr.set_field(this, "name", jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "version", jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "VERSION")]))
        let l_width = jr.as_i(jr.call(l_properties, "getInt_1", [jr.get_field(l_gd_project_strings, "WINDOW_WIDTH")]))
        let l_height = jr.as_i(jr.call(l_properties, "getInt_1", [jr.get_field(l_gd_project_strings, "WINDOW_HEIGHT")]))
        jr.set_field(this, "gameResolutionSize", jr.new("GameRectangle", [jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"), l_width, l_height]))
        jr.set_field(this, "maxFPS", jr.as_i(jr.call(l_properties, "getInt_1", [jr.get_field(l_gd_project_strings, "MAX_FPS")])))
        jr.set_field(this, "minFPS", jr.as_i(jr.call(l_properties, "getInt_1", [jr.get_field(l_gd_project_strings, "MIN_FPS")])))
        jr.set_field(this, "verticalSyncActivatedByDefault", jr.call(l_properties, "getBoolean_1", [jr.get_field(l_gd_project_strings, "VERTICAL_SYNC")]))
        jr.set_field(this, "scaleMode", jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "SCALE_MODE")]))
        jr.set_field(this, "adaptGameResolutionAtRuntime", case jr.truth(jr.call(l_properties, "has_1", [jr.get_field(l_gd_project_strings, "ADAPT_GAME_RESOLUTION_AT_RUNTIME")])) { True -> jr.call(l_properties, "getBoolean_1", [jr.get_field(l_gd_project_strings, "ADAPT_GAME_RESOLUTION_AT_RUNTIME")]) False -> jr.JBool(False) })
        jr.set_field(this, "sizeOnStartupMode", jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "SIZE_ON_STARTUP_MODE")]))
        jr.set_field(this, "projectUuid", case jr.truth(jr.call(l_properties, "has_1", [jr.get_field(l_gd_project_strings, "PROJECT_UUID")])) { True -> jr.call(l_properties, "getString_1", [jr.get_field(l_gd_project_strings, "PROJECT_UUID")]) False -> jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING") })
        let l_resource_j_s_o_n_object = jr.call(l_game_as_configuration, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "RESOURCES")])
        jr.set_field(this, "resourcesManager", jr.new("GDResourcesManager", [l_resource_j_s_o_n_object]))
        let l_object_factory = jr.call_static("GDObjectFactory", "getInstance_0", [])
        let l_object_j_s_o_n_array = jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "OBJECTS")])
        let l_size = jr.cell(jr.as_i(jr.call(l_object_j_s_o_n_array, "length_0", [])))
        let l_object_j_s_o_n_object = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_object_j_s_o_n_object, jr.call(l_object_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "objectList"), "add_1", [jr.call(l_object_factory, "create_1", [jr.get(l_object_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "OBJECTS"), jr.call(jr.get_field(this, "objectList"), "size_0", [])), this, jr.get_field(this, "LOAD")])
        let l_variable_j_s_o_n_array = jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "VARIABLES")])
        jr.set(l_size, jr.as_i(jr.call(l_variable_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "variableList"), "add_1", [jr.new("GDVariable", [jr.call(l_variable_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "VARIABLES"), jr.call(jr.get_field(this, "variableList"), "size_0", [])), this, jr.get_field(this, "LOAD")])
        let l_layouts_j_s_o_n_array = jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "LAYOUTS")])
        jr.set(l_size, jr.as_i(jr.call(l_layouts_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_object_j_s_o_n_object, jr.call(l_layouts_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "layoutList"), "add_1", [jr.new("GDLayout", [jr.get(l_object_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "LAYOUTS"), jr.call(jr.get_field(this, "layoutList"), "size_0", [])), this, jr.get_field(this, "LOAD")])
        let l_external_layouts_j_s_o_n_array = jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EXTERNAL_LAYOUTS")])
        jr.set(l_size, jr.as_i(jr.call(l_external_layouts_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_object_j_s_o_n_object, jr.call(l_external_layouts_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.call(jr.get_field(this, "externalLayoutList"), "add_1", [jr.new("GDExternalLayout", [jr.get(l_object_j_s_o_n_object)])])
            Nil
        })
            Nil
        }
        jr.call(jr.get_field(this, "logUtil"), "putF_3", [jr.concat(jr.get_field(this, "EXTERNAL_LAYOUT"), jr.call(jr.get_field(this, "externalLayoutList"), "size_0", [])), this, jr.get_field(this, "LOAD")])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDProject",
        "org.allbinary.gdevelop.json.GDProject",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull), #("LOAD", jr.JNull), #("OBJECTS", jr.JNull), #("VARIABLES", jr.JNull), #("LAYOUTS", jr.JNull), #("EXTERNAL_LAYOUT", jr.JNull), #("gdIde", jr.JNull), #("packageName", jr.JNull), #("name", jr.JNull), #("version", jr.JNull), #("gameResolutionSize", jr.JNull), #("maxFPS", jr.JInt(0)), #("minFPS", jr.JInt(0)), #("verticalSyncActivatedByDefault", jr.JBool(False)), #("scaleMode", jr.JNull), #("adaptGameResolutionAtRuntime", jr.JBool(False)), #("sizeOnStartupMode", jr.JNull), #("projectUuid", jr.JNull), #("resourcesManager", jr.JNull), #("objectList", jr.JNull), #("variableList", jr.JNull), #("layoutList", jr.JNull), #("externalLayoutList", jr.JNull)],
        [],
        [
            jr.Method("load_1", ["JSONObject"], False, c1_m24__load), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

