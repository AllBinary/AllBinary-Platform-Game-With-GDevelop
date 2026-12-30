// Generated Code Do Not Modify
// package org.allbinary.gdevelop.json
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDVariable

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "childVariableMap", jr.new("ABHashMap", []))
    jr.set_field(this, "childVariableList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_json_object] = jargs
    jr.super_init("Object", this, [])
    c1_jfields(this)
        let l_gd_project_strings = jr.call_static("GDProjectStrings", "getInstance_0", [])
        let l_type_factory = jr.call_static("GDTypeFactory", "getInstance_0", [])
        jr.set_field(this, "type", jr.call(l_type_factory, "get_1", [jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "TYPE")])]))
        let l_string = jr.cell(jr.JNull)
        let l_value = jr.cell(jr.as_d(jr.JDouble(0.0)))
        let l_bool_value = jr.cell(jr.JBool(False))
        case jr.truth(jr.call(l_type_factory, "isPrimitive_1", [jr.get_field(this, "type")])) {
            True -> {
            case jr.truth(jr.eq(jr.get_field(this, "type"), jr.get_field(l_type_factory, "STRING"))) {
                True -> {
                jr.set(l_string, jr.call(l_json_object, "getString_1", [jr.get_field(l_gd_project_strings, "VALUE")]))
                jr.set(l_value, jr.as_d(jr.JDouble(0.0)))
                jr.set(l_bool_value, jr.JBool(False))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.get_field(this, "type"), jr.get_field(l_type_factory, "NUMBER"))) {
                True -> {
                jr.set(l_string, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
                jr.set(l_value, jr.as_d(jr.call(l_json_object, "getDouble_1", [jr.get_field(l_gd_project_strings, "VALUE")])))
                jr.set(l_bool_value, jr.JBool(False))
                Nil
            }
                False -> case jr.truth(jr.eq(jr.get_field(this, "type"), jr.get_field(l_type_factory, "BOOLEAN"))) {
                True -> {
                jr.set(l_string, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
                jr.set(l_value, jr.as_d(jr.JDouble(0.0)))
                jr.set(l_bool_value, jr.call(l_json_object, "getBoolean_1", [jr.get_field(l_gd_project_strings, "VALUE")]))
                Nil
            }
                False -> {
                jr.set(l_string, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
                jr.set(l_value, jr.as_d(jr.JDouble(0.0)))
                jr.set(l_bool_value, jr.JBool(False))
                Nil
            }
            }
            }
            }
            Nil
        }
            False -> {
            jr.set(l_string, jr.get_field(jr.call_static("StringUtil", "getInstance_0", []), "EMPTY_STRING"))
            jr.set(l_value, jr.as_d(jr.JDouble(0.0)))
            jr.set(l_bool_value, jr.JBool(False))
            case jr.truth(jr.call(l_json_object, "has_1", [jr.get_field(l_gd_project_strings, "CHILDREN")])) {
                True -> {
                let l_variable_j_s_o_n_array = jr.call(l_json_object, "getJSONArray_1", [jr.get_field(l_gd_project_strings, "CHILDREN")])
                let l_size = jr.as_i(jr.call(l_variable_j_s_o_n_array, "length_0", []))
                let l_child_j_s_o_n_object = jr.cell(jr.JNull)
                {
                    let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                    jr.set(l_child_j_s_o_n_object, jr.call(l_variable_j_s_o_n_array, "getJSONObject_1", [jr.get(l_index)]))
                    case jr.truth(jr.eq(jr.get_field(this, "type"), jr.get_field(l_type_factory, "STRUCTURE"))) {
                        True -> {
                        jr.call(jr.get_field(this, "childVariableMap"), "put_2", [jr.call(jr.get(l_child_j_s_o_n_object), "getString_1", [jr.get_field(l_gd_project_strings, "NAME")]), jr.new("GDVariable", [jr.get(l_child_j_s_o_n_object)])])
                        Nil
                    }
                        False -> case jr.truth(jr.eq(jr.get_field(this, "type"), jr.get_field(l_type_factory, "ARRAY"))) {
                        True -> {
                        jr.call(jr.get_field(this, "childVariableList"), "add_1", [jr.new("GDVariable", [jr.get(l_child_j_s_o_n_object)])])
                        Nil
                    }
                        False -> Nil
                    }
                    }
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            Nil
        }
        }
        jr.set_field(this, "string", jr.get(l_string))
        jr.set_field(this, "value", jr.as_d(jr.get(l_value)))
        jr.set_field(this, "boolValue", jr.get(l_bool_value))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDVariable",
        "org.allbinary.gdevelop.json.GDVariable",
        "Object",
        [],
        False,
        [#("type", jr.JNull), #("string", jr.JNull), #("value", jr.JDouble(0.0)), #("boolValue", jr.JBool(False)), #("childVariableMap", jr.JNull), #("childVariableList", jr.JNull)],
        [],
        [
            jr.Method("jinit_1", ["JSONObject"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}

