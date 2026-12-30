// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDInitialInstance

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "numberPropertiesMap", jr.new("ABHashMap", []))
    jr.set_field(this, "stringPropertiesMap", jr.new("ABHashMap", []))
    jr.set_field(this, "initialVariableList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit14(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        jr.set_field(this, "name", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
        jr.set_field(this, "x", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "X")])))
        jr.set_field(this, "y", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "Y")])))
        jr.set_field(this, "angle", jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "ANGLE")])))
        jr.set_field(this, "zOrder", jr.as_i(jr.call(l_json_object, "getInt_1", [jr.get_field(l_gd_project_strings, "Z_ORDER")])))
        jr.set_field(this, "personalizedSize", jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "CUSTOM_SIZE")]))
        jr.set_field(this, "layer", jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "LAYER")]))
        jr.set_field(this, "width", jr.as_d(case jr.truth(case jr.truth(jr.get_field(this, "personalizedSize")) { True -> jr.JBool(True) False -> jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "WIDTH")]) }) { True -> jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "WIDTH")]) False -> jr.JInt(0) }))
        jr.set_field(this, "height", jr.as_d(case jr.truth(case jr.truth(jr.get_field(this, "personalizedSize")) { True -> jr.JBool(True) False -> jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "HEIGHT")]) }) { True -> jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "HEIGHT")]) False -> jr.JInt(0) }))
        jr.set_field(this, "persistentUuid", case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "PERSISTED_UUID")])) { True -> jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "PERSISTED_UUID")]) False -> jr.JStr("") })
        let l_number_properties_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "NUMBER_PROPERTIES")])
        let l_size = jr.cell(jr.as_i(jr.call(l_number_properties_j_s_o_n_array, "length_0", [])))
        let l_next_j_s_o_n_object = jr.cell(jr.JNull)
        let l_name = jr.cell(jr.JNull)
        let l_value_as_double = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_number_properties_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.set(l_name, jr.call(jr.get(l_next_j_s_o_n_object), "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
            jr.set(l_value_as_double, jr.call(jr.get(l_next_j_s_o_n_object), "getDouble_1", [jr.get_field(l_gd_project_strings, "VALUE")]))
            jr.call(jr.get_field(this, "numberPropertiesMap"), "put_2", [jr.get(l_name), jr.get(l_value_as_double)])
            Nil
        })
            Nil
        }
        let l_string_properties_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "STRING_PROPERTIES")])
        jr.set(l_size, jr.as_i(jr.call(l_string_properties_j_s_o_n_array, "length_0", [])))
        let l_value = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_next_j_s_o_n_object, jr.call(l_string_properties_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
            jr.set(l_name, jr.call(jr.get(l_next_j_s_o_n_object), "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]))
            jr.set(l_value, jr.call(jr.get(l_next_j_s_o_n_object), "getString_1", [jr.get_field(l_gd_project_strings, "VALUE")]))
            jr.call(jr.get_field(this, "stringPropertiesMap"), "put_2", [jr.get(l_name), jr.get(l_value)])
            Nil
        })
            Nil
        }
        let l_variable_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "INITIAL_VARIABLE")])
        jr.set(l_size, jr.as_i(jr.call(l_variable_j_s_o_n_array, "length_0", [])))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.get_field(this, "initialVariableList"), "add_1", [jr.new("GDVariable", [jr.call(l_variable_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)])])])
            Nil
        })
            Nil
        }
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInitialInstance",
        "org.allbinary.gdevelop.json.GDInitialInstance",
        "Object",
        [],
        False,
        [#("numberPropertiesMap", jr.JNull), #("stringPropertiesMap", jr.JNull), #("name", jr.JNull), #("x", jr.JDouble(0.0)), #("y", jr.JDouble(0.0)), #("angle", jr.JDouble(0.0)), #("zOrder", jr.JInt(0)), #("layer", jr.JNull), #("personalizedSize", jr.JBool(False)), #("width", jr.JDouble(0.0)), #("height", jr.JDouble(0.0)), #("initialVariableList", jr.JNull), #("persistentUuid", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit14)],
        c1_jfields,
        c1_jclinit,
    )
}

