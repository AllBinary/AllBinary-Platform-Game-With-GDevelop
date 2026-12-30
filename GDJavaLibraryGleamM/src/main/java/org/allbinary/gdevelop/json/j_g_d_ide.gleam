// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDIde

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "author", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "packageName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "orientation", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "latestCompilationDirectory", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "platformSpecificAssets", jr.get_static("JSONObject", "NULL_JSONOBJECT"))
    jr.set_field(this, "loadingScreen", jr.get_static("JSONObject", "NULL_JSONOBJECT"))
    jr.set_field(this, "extensionProperties", jr.get_static("JSONArray", "NULL_JSONARRAY"))
    jr.set_field(this, "currentPlatformName", jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
    jr.set_field(this, "platforms", jr.get_static("JSONArray", "NULL_JSONARRAY"))
    jr.set_field(this, "objectsGroups", jr.get_static("JSONArray", "NULL_JSONARRAY"))
    jr.set_field(this, "externalEvents", jr.get_static("JSONArray", "NULL_JSONARRAY"))
    jr.set_field(this, "eventsFunctionsExtensions", jr.get_static("JSONArray", "NULL_JSONARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m18__load(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_as_configuration] = jargs
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_version_j_s_o_n_object = jr.call(l_game_as_configuration, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "GD_VERSION")])
        jr.set_field(this, "major", jr.as_i(jr.call(l_version_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "MAJOR")])))
        jr.set_field(this, "minor", jr.as_i(jr.call(l_version_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "MINOR")])))
        jr.set_field(this, "build", jr.as_i(jr.call(l_version_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "BUILD")])))
        jr.set_field(this, "revision", jr.as_i(jr.call(l_version_j_s_o_n_object, "getInt_1", [jr.get_field(l_gd_project_strings, "REVISION")])))
        let l_properties_j_s_o_n_object = jr.call(l_game_as_configuration, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "PROPERTIES")])
        jr.set_field(this, "author", jr.call(l_properties_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "AUTHOR")]))
        jr.set_field(this, "packageName", jr.call(l_properties_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "PACKAGE_NAME")]))
        jr.set_field(this, "orientation", jr.call(l_properties_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "ORIENTATION")]))
        jr.set_field(this, "folderProject", jr.call(l_properties_j_s_o_n_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "FOLDER_PROJECT")]))
        jr.set_field(this, "latestCompilationDirectory", jr.call(l_properties_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "LATEST_COMPILATION_DIRECTORY")]))
        jr.set_field(this, "platformSpecificAssets", jr.call(l_properties_j_s_o_n_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "PLATFORM_SPECIFIC_ASSETS")]))
        jr.set_field(this, "loadingScreen", jr.call(l_properties_j_s_o_n_object, "getJSONObject_1", [jr.get_field(l_gd_project_strings, "LOADING_SCREEN")]))
        jr.set_field(this, "extensionProperties", case jr.truth(jr.call(l_properties_j_s_o_n_object, "has_1", [jr.get_field(l_gd_project_strings, "EXTENSION_PROPERTIES")])) { True -> jr.call(l_properties_j_s_o_n_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EXTENSION_PROPERTIES")]) False -> jr.get_static("JSONArray", "NULL_JSONARRAY") })
        jr.set_field(this, "currentPlatformName", jr.call(l_properties_j_s_o_n_object, "getString_1", [jr.get_field(l_gd_project_strings, "CURRENT_PLATFORM")]))
        jr.set_field(this, "platforms", jr.call(l_properties_j_s_o_n_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "PLATFORMS")]))
        jr.set_field(this, "objectsGroups", jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "OBJECT_GROUPS")]))
        jr.set_field(this, "externalEvents", jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EXTERNAL_EVENTS")]))
        jr.set_field(this, "eventsFunctionsExtensions", jr.call(l_game_as_configuration, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "EVENTS_FUNCTIONS_EXTENSIONS")]))
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDIde",
        "org.allbinary.gdevelop.json.GDIde",
        "Object",
        [],
        False,
        [#("major", jr.JInt(0)), #("minor", jr.JInt(0)), #("build", jr.JInt(0)), #("revision", jr.JInt(0)), #("author", jr.JNull), #("packageName", jr.JNull), #("orientation", jr.JNull), #("folderProject", jr.JBool(False)), #("latestCompilationDirectory", jr.JNull), #("platformSpecificAssets", jr.JNull), #("loadingScreen", jr.JNull), #("extensionProperties", jr.JNull), #("currentPlatformName", jr.JNull), #("platforms", jr.JNull), #("objectsGroups", jr.JNull), #("externalEvents", jr.JNull), #("eventsFunctionsExtensions", jr.JNull)],
        [],
        [
            jr.Method("load_1", ["JSONObject"], False, c1_m18__load), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

