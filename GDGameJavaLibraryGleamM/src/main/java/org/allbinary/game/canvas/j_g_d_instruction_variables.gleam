// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDInstructionVariables

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "dynamic", jr.new("WeakHashMap", []))
    jr.set_field(this, "fields", jr.new("HashMap", []))
    jr.set_field(this, "removed", jr.new("Object", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__reset(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.call(jr.get_field(this, "dynamic"), "clear_0", [])
    jr.JNull
}

fn c1_m5__field(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_key] = jargs
    jr.method(fn() {
            let l_type = jr.call(l_owner, "getClass_0", [])
            case jr.truth(jr.not(jr.call(jr.get_field(this, "fields"), "containsKey_1", [l_type]))) {
            True -> {
            let l_names = jr.new("HashMap", [])
            jr.for_each_simple(jr.call(l_type, "getFields_0", []), fn(l_field) { {
                case jr.truth(jr.not(jr.call_static("Modifier", "isStatic_1", [jr.call(l_field, "getModifiers_0", [])]))) {
                    True -> {
                    let l_previous = jr.call(l_names, "get_1", [jr.call(l_field, "getName_0", [])])
                    case jr.truth(case jr.truth(jr.eq(l_previous, jr.JNull)) { True -> jr.JBool(True) False -> jr.call(jr.call(l_previous, "getDeclaringClass_0", []), "isAssignableFrom_1", [jr.call(l_field, "getDeclaringClass_0", [])]) }) {
                        True -> {
                        jr.call(l_names, "put_2", [jr.call(l_field, "getName_0", []), l_field])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            jr.call(jr.get_field(this, "fields"), "put_2", [l_type, l_names])
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.not(jr.call(l_key, "isEmpty_0", []))) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_key, "charAt_1", [jr.JInt(0)])]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.call(jr.get_field(this, "fields"), "get_1", [l_type]), "get_1", [jr.concat(jr.JStr("_"), l_key)]))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(jr.call(jr.get_field(this, "fields"), "get_1", [l_type]), "get_1", [l_key]))
        jr.JNull
    })
}

fn c1_m6__get(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path] = jargs
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.eq(l_owner, jr.JNull)) { True -> jr.JBool(True) False -> jr.eq(l_owner, jr.get_field(this, "removed")) }) {
            True -> {
            jr.ret(jr.get_field(this, "removed"))
            Nil
        }
            False -> Nil
        }
            let l_dot = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(46)]))
            case jr.truth(jr.gt(l_dot, jr.JInt(0))) {
            True -> {
            jr.ret(jr.call(this, "get_2", [jr.call(this, "get_2", [l_owner, jr.call(l_path, "substring_2", [jr.JInt(0), l_dot])]), jr.call(l_path, "substring_1", [jr.add(l_dot, jr.JInt(1))])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.call(l_owner, "getClass_0", []), "isArray_0", [])) { True -> jr.not(jr.call(l_path, "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_path, "charAt_1", [jr.JInt(0)])]) False -> jr.JBool(False) }) {
            True -> {
            let l_index = jr.as_i(jr.call_static("Integer", "parseInt_1", [l_path]))
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.lt(l_index, jr.call_static("Array", "getLength_1", [l_owner])) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call_static("Array", "get_2", [l_owner, l_index]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_owner, "ArrayList")) { True -> jr.JBool(True) False -> jr.instance_of(l_owner, "BasicArrayList") }) { True -> jr.not(jr.call(l_path, "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_path, "charAt_1", [jr.JInt(0)])]) False -> jr.JBool(False) }) {
            True -> {
            let l_index = jr.as_i(jr.call_static("Integer", "parseInt_1", [l_path]))
            case jr.truth(jr.instance_of(l_owner, "ArrayList")) {
                True -> {
                let l_list = l_owner
                jr.ret(case jr.truth(jr.lt(l_index, jr.call(l_list, "size_0", []))) { True -> jr.call(l_list, "get_1", [l_index]) False -> jr.get_field(this, "removed") })
                Nil
            }
                False -> Nil
            }
            let l_list = l_owner
            jr.ret(case jr.truth(jr.lt(l_index, jr.call(l_list, "size_0", []))) { True -> jr.call(l_list, "get_1", [l_index]) False -> jr.get_field(this, "removed") })
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_owner, "Map")) {
            True -> {
            jr.ret(jr.call(l_owner, "get_1", [l_path]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(jr.call(jr.get_field(this, "dynamic"), "containsKey_1", [l_owner])) { True -> jr.call(jr.call(jr.get_field(this, "dynamic"), "get_1", [l_owner]), "containsKey_1", [l_path]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.call(jr.call(jr.get_field(this, "dynamic"), "get_1", [l_owner]), "get_1", [l_path]))
            Nil
        }
            False -> Nil
        }
            let l_field = jr.call(this, "field_2", [l_owner, l_path])
            case jr.truth(jr.eq(l_field, jr.JNull)) {
            True -> {
            case jr.truth(jr.instance_of(l_owner, "GDVariableNames")) {
                True -> {
                let l_value = jr.call(l_owner, "getVariableByName_1", [l_path])
                case jr.truth(jr.ne(l_value, jr.get_field(jr.call_static("GDVariableNameUtil", "getInstance_0", []), "NOT_FOUND"))) {
                    True -> {
                    jr.ret(l_value)
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.get_field(this, "removed"))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.call(l_field, "get_1", [l_owner]))
        jr.JNull
    })
}

fn c1_m7__has(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path] = jargs
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(l_path, "indexOf_1", [jr.JChar(46)]), jr.JInt(0))) {
            True -> {
            let l_dot = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(46)]))
            jr.ret(case jr.truth(jr.call(this, "has_2", [l_owner, jr.call(l_path, "substring_2", [jr.JInt(0), l_dot])])) { True -> jr.call(this, "has_2", [jr.call(this, "get_2", [l_owner, jr.call(l_path, "substring_2", [jr.JInt(0), l_dot])]), jr.call(l_path, "substring_1", [jr.add(l_dot, jr.JInt(1))])]) False -> jr.JBool(False) })
            Nil
        }
            False -> Nil
        }
            let l_value = jr.call(this, "get_2", [l_owner, l_path])
            jr.ret(case jr.truth(jr.ne(l_value, jr.get_field(this, "removed"))) { True -> jr.ne(l_value, jr.JNull) False -> jr.JBool(False) })
        jr.JNull
    })
}

fn c1_m8__convert(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.eq(l_type, jr.class_of("String"))) {
            True -> {
            jr.ret(jr.call(l_value, "toString_0", []))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "Number")) {
            True -> {
            let l_number = l_value
            case jr.truth(jr.eq(l_type, jr.get_static("Integer", "TYPE"))) {
                True -> {
                jr.ret(jr.call(l_number, "intValue_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_type, jr.get_static("Long", "TYPE"))) {
                True -> {
                jr.ret(jr.call(l_number, "longValue_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_type, jr.get_static("Float", "TYPE"))) {
                True -> {
                jr.ret(jr.call(l_number, "floatValue_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_type, jr.get_static("Double", "TYPE"))) {
                True -> {
                jr.ret(jr.call(l_number, "doubleValue_0", []))
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.eq(l_type, jr.get_static("Short", "TYPE"))) {
                True -> {
                jr.ret(jr.call(l_number, "shortValue_0", []))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            jr.ret(l_value)
        jr.JNull
    })
}

fn c1_m9__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_value] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_path, "isEmpty_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_dot = jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(46)]))
            case jr.truth(jr.gt(l_dot, jr.JInt(0))) {
            True -> {
            let l_name = jr.call(l_path, "substring_2", [jr.JInt(0), l_dot])
            case jr.truth(jr.not(jr.call(this, "has_2", [l_owner, l_name]))) {
                True -> {
                jr.call(this, "set_3", [l_owner, l_name, jr.new("HashMap", [])])
                Nil
            }
                False -> Nil
            }
            jr.call(this, "set_3", [jr.call(this, "get_2", [l_owner, l_name]), jr.call(l_path, "substring_1", [jr.add(l_dot, jr.JInt(1))]), l_value])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.call(l_owner, "getClass_0", []), "isArray_0", [])) { True -> jr.call_static("Character", "isDigit_1", [jr.call(l_path, "charAt_1", [jr.JInt(0)])]) False -> jr.JBool(False) }) { True -> jr.ne(l_value, jr.get_field(this, "removed")) False -> jr.JBool(False) }) {
            True -> {
            let l_index = jr.as_i(jr.call_static("Integer", "parseInt_1", [l_path]))
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.lt(l_index, jr.call_static("Array", "getLength_1", [l_owner])) False -> jr.JBool(False) }) {
                True -> {
                jr.call_static("Array", "set_3", [l_owner, l_index, jr.call_static("GDInstructionVariables", "convert_2", [jr.call(jr.call(l_owner, "getClass_0", []), "getComponentType_0", []), l_value])])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_owner, "Map")) {
            True -> {
            let l_values = l_owner
            case jr.truth(jr.eq(l_value, jr.get_field(this, "removed"))) {
                True -> {
                jr.call(l_values, "remove_1", [l_path])
                Nil
            }
                False -> {
                jr.call(l_values, "put_2", [l_path, l_value])
                Nil
            }
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_field = jr.call(this, "field_2", [l_owner, l_path])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.eq(l_field, jr.JNull)) { True -> jr.ne(l_value, jr.get_field(this, "removed")) False -> jr.JBool(False) }) { True -> jr.instance_of(l_owner, "GDVariableNames") False -> jr.JBool(False) }) { True -> jr.call(l_owner, "setVariableByName_2", [l_path, l_value]) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(l_field, jr.JNull)) { True -> jr.ne(l_value, jr.get_field(this, "removed")) False -> jr.JBool(False) }) { True -> jr.not(jr.call_static("Modifier", "isFinal_1", [jr.call(l_field, "getModifiers_0", [])])) False -> jr.JBool(False) }) { True -> case jr.truth(jr.not(jr.call(jr.call(l_field, "getType_0", []), "isPrimitive_0", []))) { True -> jr.JBool(True) False -> jr.not(jr.instance_of(l_value, "String")) } False -> jr.JBool(False) }) { True -> case jr.truth(jr.not(jr.call(jr.call(l_value, "getClass_0", []), "isArray_0", []))) { True -> jr.JBool(True) False -> jr.call(jr.call(l_field, "getType_0", []), "isAssignableFrom_1", [jr.call(l_value, "getClass_0", [])]) } False -> jr.JBool(False) }) {
            True -> {
            jr.call(l_field, "set_2", [l_owner, jr.call_static("GDInstructionVariables", "convert_2", [jr.call(l_field, "getType_0", []), l_value])])
            case jr.truth(jr.call(jr.get_field(this, "dynamic"), "containsKey_1", [l_owner])) {
                True -> {
                jr.call(jr.call(jr.get_field(this, "dynamic"), "get_1", [l_owner]), "remove_1", [l_path])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            jr.call(this, "putDynamic_3", [l_owner, l_path, l_value])
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m10__putdynamic(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_value] = jargs
        case jr.truth(jr.not(jr.call(jr.get_field(this, "dynamic"), "containsKey_1", [l_owner]))) {
            True -> {
            jr.call(jr.get_field(this, "dynamic"), "put_2", [l_owner, jr.new("HashMap", [])])
            Nil
        }
            False -> Nil
        }
        jr.call(jr.call(jr.get_field(this, "dynamic"), "get_1", [l_owner]), "put_2", [l_path, l_value])
    jr.JNull
}

fn c1_m11__appendall(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_source, l_name] = jargs
    jr.method(fn() {
            let l_array = jr.call(this, "get_2", [l_owner, l_source])
            let l_target = jr.call(this, "get_2", [l_owner, l_name])
            case jr.truth(case jr.truth(jr.instance_of(l_array, "StringArrArr")) { True -> jr.instance_of(l_target, "StringArrArr") False -> jr.JBool(False) }) {
            True -> {
            let l_rows = l_array
            let l_previous = l_target
            let l_joined = jr.new_array("L", 2, [jr.add(jr.alen(l_previous), jr.alen(l_rows))])
            jr.call_static("System", "arraycopy_5", [l_previous, jr.JInt(0), l_joined, jr.JInt(0), jr.alen(l_previous)])
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.alen(l_rows)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_joined, jr.add(jr.alen(l_previous), jr.get(l_index)), jr.call_static("Arrays", "copyOf_2", [jr.aget(l_rows, jr.get(l_index)), jr.alen(jr.aget(l_rows, jr.get(l_index)))]))
                Nil
            })
                Nil
            }
            jr.call(this, "set_3", [l_owner, l_name, l_joined])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_start = jr.as_i(jr.call_static("Array", "getLength_1", [l_target]))
            let l_size = jr.as_i(jr.call_static("Array", "getLength_1", [l_array]))
            let l_result = jr.call_static("Array", "newInstance_2", [jr.call(jr.call(l_target, "getClass_0", []), "getComponentType_0", []), jr.add(l_start, l_size)])
            jr.call_static("System", "arraycopy_5", [l_target, jr.JInt(0), l_result, jr.JInt(0), l_start])
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), l_size) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_value = jr.call_static("Array", "get_2", [l_array, jr.get(l_i)])
            case jr.truth(jr.instance_of(l_value, "StringArr")) {
                True -> {
                jr.call_static("Array", "set_3", [l_result, jr.add(l_start, jr.get(l_i)), jr.call_static("Arrays", "copyOf_2", [l_value, jr.alen(l_value)])])
                Nil
            }
                False -> {
                jr.call_static("Array", "set_3", [l_result, jr.add(l_start, jr.get(l_i)), l_value])
                Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.call(this, "set_3", [l_owner, l_name, l_result])
        jr.JNull
    })
}

fn c1_m12__reorder(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_name, l_shuffle] = jargs
        let l_array = jr.call(this, "get_2", [l_owner, l_name])
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call_static("Array", "getLength_1", [l_array]), jr.JInt(1))))
            jr.for_simple(fn() { jr.gt(jr.get(l_i), jr.JInt(0)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            case jr.truth(l_shuffle) {
                True -> {
                let l_pick = jr.as_i(jr.to_i(jr.mul(jr.call_static("Math", "random_0", []), jr.to_d(jr.add(jr.get(l_i), jr.JInt(1))))))
                let l_value = jr.call_static("Array", "get_2", [l_array, jr.get(l_i)])
                jr.call_static("Array", "set_3", [l_array, jr.get(l_i), jr.call_static("Array", "get_2", [l_array, l_pick])])
                jr.call_static("Array", "set_3", [l_array, l_pick, l_value])
                Nil
            }
                False -> {
                let l_minimum = jr.cell(jr.as_i(jr.get(l_i)))
                {
                    let l_j = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_j), jr.get(l_i)) }, fn() { jr.incr(fn() { jr.get(l_j) }, fn(jv) { jr.set(l_j, jv) }, 1, True) Nil }, fn() {
                    case jr.truth(jr.lt(jr.call_static("Double", "parseDouble_1", [jr.call(jr.call_static("Array", "get_2", [l_array, jr.get(l_j)]), "toString_0", [])]), jr.call_static("Double", "parseDouble_1", [jr.call(jr.call_static("Array", "get_2", [l_array, jr.get(l_minimum)]), "toString_0", [])]))) {
                        True -> {
                        jr.set(l_minimum, jr.as_i(jr.get(l_j)))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                })
                    Nil
                }
                let l_value = jr.call_static("Array", "get_2", [l_array, jr.get(l_i)])
                jr.call_static("Array", "set_3", [l_array, jr.get(l_i), jr.call_static("Array", "get_2", [l_array, jr.get(l_minimum)])])
                jr.call_static("Array", "set_3", [l_array, jr.get(l_minimum), l_value])
                Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__pushstring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_value] = jargs
        let l_current = jr.call(this, "get_2", [l_owner, l_path])
        let l_size = jr.as_i(case jr.truth(case jr.truth(jr.ne(l_current, jr.JNull)) { True -> jr.call(jr.call(l_current, "getClass_0", []), "isArray_0", []) False -> jr.JBool(False) }) { True -> jr.call_static("Array", "getLength_1", [l_current]) False -> jr.JInt(0) })
        let l_result = jr.new_array("L", 1, [jr.add(l_size, jr.JInt(1))])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.aset(l_result, jr.get(l_index), jr.call_static("String", "valueOf_1", [jr.call_static("Array", "get_2", [l_current, jr.get(l_index)])]))
            Nil
        })
            Nil
        }
        jr.aset(l_result, l_size, l_value)
        jr.call(this, "set_3", [l_owner, l_path, l_result])
    jr.JNull
}

fn c1_m14__removechild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_child] = jargs
        case jr.truth(jr.call(this, "has_2", [l_owner, l_path])) {
            True -> {
            jr.call(this, "set_3", [jr.call(this, "get_2", [l_owner, l_path]), l_child, jr.get_field(this, "removed")])
            Nil
        }
            False -> Nil
        }
    jr.JNull
}

fn c1_m15__childkeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "has_2", [l_owner, l_path]))) {
            True -> {
            jr.ret(jr.new_array("L", 1, [jr.JInt(0)]))
            Nil
        }
            False -> Nil
        }
            let l_value = jr.call(this, "get_2", [l_owner, l_path])
            case jr.truth(jr.instance_of(l_value, "Map")) {
            True -> {
            let l_names = jr.new("ArrayList", [])
            jr.for_each_simple(jr.call(l_value, "keySet_0", []), fn(l_key) { {
                jr.call(l_names, "add_1", [jr.call_static("String", "valueOf_1", [l_key])])
                Nil
            } })
            jr.ret(jr.call(l_names, "toArray_1", [jr.new_array("L", 1, [jr.JInt(0)])]))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.call(jr.call(l_value, "getClass_0", []), "isArray_0", [])) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "ArrayList") }) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "BasicArrayList") }) {
            True -> {
            let l_indices = jr.new_array("L", 1, [jr.call(this, "count_2", [l_owner, l_path])])
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.alen(l_indices)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(l_indices, jr.get(l_index), jr.call_static("Integer", "toString_1", [jr.get(l_index)]))
                Nil
            })
                Nil
            }
            jr.ret(l_indices)
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_value, "String")) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "Boolean") }) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "Number") }) {
            True -> {
            jr.ret(jr.new_array("L", 1, [jr.JInt(0)]))
            Nil
        }
            False -> Nil
        }
            let l_names = jr.new("ArrayList", [])
            jr.for_each_simple(jr.call(jr.call(l_value, "getClass_0", []), "getFields_0", []), fn(l_field) { {
            case jr.truth(jr.not(jr.call_static("Modifier", "isStatic_1", [jr.call(l_field, "getModifiers_0", [])]))) {
                True -> {
                jr.call(l_names, "add_1", [jr.call(l_field, "getName_0", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.call(this, "structureKeys_2", [l_value, jr.call(l_names, "toArray_1", [jr.new_array("L", 1, [jr.JInt(0)])])]))
        jr.JNull
    })
}

fn c1_m16__structurekeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_structure, l_declared] = jargs
        let l_names = jr.new("ArrayList", [])
        jr.for_each_simple(l_declared, fn(l_name) { {
            case jr.truth(jr.call(this, "has_2", [l_structure, l_name])) {
                True -> {
                jr.call(l_names, "add_1", [l_name])
                Nil
            }
                False -> Nil
            }
            Nil
        } })
        case jr.truth(jr.call(jr.get_field(this, "dynamic"), "containsKey_1", [l_structure])) {
            True -> {
            jr.for_each_simple(jr.call(jr.call(jr.get_field(this, "dynamic"), "get_1", [l_structure]), "keySet_0", []), fn(l_name) { {
                case jr.truth(case jr.truth(jr.not(jr.call(l_names, "contains_1", [l_name]))) { True -> jr.call(this, "has_2", [l_structure, l_name]) False -> jr.JBool(False) }) {
                    True -> {
                    jr.call(l_names, "add_1", [l_name])
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
            Nil
        }
            False -> Nil
        }
    jr.call(l_names, "toArray_1", [jr.new_array("L", 1, [jr.JInt(0)])])
}

fn c1_m17__count(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_name] = jargs
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "has_2", [l_owner, l_name]))) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_value = jr.call(this, "get_2", [l_owner, l_name])
            case jr.truth(jr.call(jr.call(l_value, "getClass_0", []), "isArray_0", [])) {
            True -> {
            jr.ret(jr.as_i(jr.call_static("Array", "getLength_1", [l_value])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "Map")) {
            True -> {
            jr.ret(jr.as_i(jr.call(l_value, "size_0", [])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "ArrayList")) {
            True -> {
            jr.ret(jr.as_i(jr.call(l_value, "size_0", [])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_value, "BasicArrayList")) {
            True -> {
            jr.ret(jr.as_i(jr.call(l_value, "size_0", [])))
            Nil
        }
            False -> Nil
        }
            case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "String") }) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "Boolean") }) {
            True -> {
            jr.ret(jr.as_i(jr.JInt(0)))
            Nil
        }
            False -> Nil
        }
            let l_count = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_each_simple(jr.call(jr.call(l_value, "getClass_0", []), "getDeclaredFields_0", []), fn(l_field) { {
            case jr.truth(case jr.truth(case jr.truth(jr.call_static("Modifier", "isPublic_1", [jr.call(l_field, "getModifiers_0", [])])) { True -> jr.not(jr.call_static("Modifier", "isStatic_1", [jr.call(l_field, "getModifiers_0", [])])) False -> jr.JBool(False) }) { True -> jr.call(this, "has_2", [l_value, jr.call(l_field, "getName_0", [])]) False -> jr.JBool(False) }) {
                True -> {
                jr.incr(fn() { jr.get(l_count) }, fn(jv) { jr.set(l_count, jv) }, 1, True)
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.as_i(jr.get(l_count)))
        jr.JNull
    })
}

fn c1_m18__removeat(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "has_2", [l_owner, l_path]))) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_current = jr.call(this, "get_2", [l_owner, l_path])
            case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(jr.call(l_current, "getClass_0", []), "isArray_0", []))) { True -> jr.not(jr.instance_of(l_current, "BasicArrayList")) False -> jr.JBool(False) }) { True -> jr.not(jr.instance_of(l_current, "ArrayList")) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_size = jr.as_i(jr.call(this, "count_2", [l_owner, l_path]))
            let l_position = jr.as_i(case jr.truth(jr.lt(l_index, jr.JInt(0))) { True -> jr.call_static("Math", "max_2", [jr.JInt(0), jr.add(l_size, l_index)]) False -> l_index })
            case jr.truth(jr.ge(l_position, l_size)) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_current, "ArrayList")) {
            True -> {
            jr.call(l_current, "remove_1", [l_position])
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.call(this, "resize_5", [l_owner, l_path, l_position, jr.JInt(0), jr.JBool(False)])
        jr.JNull
    })
}

fn c1_m19__resize(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_name, l_index, l_number, l_push] = jargs
    let l_index = jr.as_i(l_index)
    let l_number = jr.as_d(l_number)
    jr.method(fn() {
            case jr.truth(jr.not(jr.call(this, "has_2", [l_owner, l_name]))) {
            True -> {
            case jr.truth(l_push) {
                True -> {
                jr.call(this, "set_3", [l_owner, l_name, jr.array_of("D", [l_number])])
                Nil
            }
                False -> Nil
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_array = jr.call(this, "get_2", [l_owner, l_name])
            let l_size = jr.as_i(jr.call(this, "count_2", [l_owner, l_name]))
            case jr.truth(case jr.truth(jr.not(l_push)) { True -> case jr.truth(jr.lt(l_index, jr.JInt(0))) { True -> jr.JBool(True) False -> jr.ge(l_index, l_size) } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.instance_of(l_array, "BasicArrayList")) {
            True -> {
            let l_list = l_array
            case jr.truth(l_push) {
                True -> {
                jr.call(l_list, "add_1", [jr.call_static("Double", "valueOf_1", [l_number])])
                Nil
            }
                False -> {
                jr.call(l_list, "remove_1", [l_index])
                Nil
            }
            }
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_type = jr.call(jr.call(l_array, "getClass_0", []), "getComponentType_0", [])
            case jr.truth(jr.eq(l_type, jr.JNull)) {
            True -> {
            jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Expected array "), l_name)]))
            Nil
        }
            False -> Nil
        }
            let l_result = jr.call_static("Array", "newInstance_2", [l_type, case jr.truth(l_push) { True -> jr.add(l_size, jr.JInt(1)) False -> jr.sub(l_size, jr.JInt(1)) }])
            case jr.truth(l_push) {
            True -> {
            jr.call_static("System", "arraycopy_5", [l_array, jr.JInt(0), l_result, jr.JInt(0), l_size])
            jr.call_static("Array", "set_3", [l_result, l_size, jr.call_static("GDInstructionVariables", "convert_2", [l_type, l_number])])
            Nil
        }
            False -> {
            jr.call_static("System", "arraycopy_5", [l_array, jr.JInt(0), l_result, jr.JInt(0), l_index])
            jr.call_static("System", "arraycopy_5", [l_array, jr.add(l_index, jr.JInt(1)), l_result, l_index, jr.sub(jr.sub(l_size, l_index), jr.JInt(1))])
            Nil
        }
        }
            jr.call(this, "set_3", [l_owner, l_name, l_result])
        jr.JNull
    })
}

fn c1_m20__collect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_any_type, l_layers] = jargs
        let l_list = jr.concat(l_any_type, jr.JStr("GDGameLayerList"))
        case jr.truth(jr.call(this, "has_2", [l_owner, l_list])) {
            True -> {
            jr.call(this, "collectList_2", [jr.call(this, "get_2", [l_owner, l_list]), l_layers])
            Nil
        }
            False -> case jr.truth(jr.call(this, "has_2", [l_owner, jr.concat(l_list, jr.JStr("OfList"))])) {
            True -> {
            jr.call(this, "collectList_2", [jr.call(this, "get_2", [l_owner, jr.concat(l_list, jr.JStr("OfList"))]), l_layers])
            Nil
        }
            False -> case jr.truth(jr.instance_of(l_owner, "GDSceneGlobals")) {
            True -> {
            let l_state = jr.get_field(l_owner, "instructions")
            case jr.truth(jr.call(jr.get_field(l_state, "layerListMap"), "containsKey_1", [l_any_type])) {
                True -> {
                jr.call(this, "collectList_2", [jr.call(jr.get_field(l_state, "layerListMap"), "get_1", [l_any_type]), l_layers])
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> Nil
        }
        }
        }
    jr.JNull
}

fn c1_m21__collectlist(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_list, l_layers] = jargs
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.call(l_list, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            let l_element = jr.call(l_list, "get_1", [jr.get(l_index)])
            case jr.truth(jr.instance_of(l_element, "GDGameLayer")) {
                True -> {
                jr.call(l_layers, "add_1", [l_element])
                Nil
            }
                False -> case jr.truth(jr.instance_of(l_element, "BasicArrayList")) {
                True -> {
                jr.call(this, "collectList_2", [l_element, l_layers])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDInstructionVariables",
        "org.allbinary.game.canvas.GDInstructionVariables",
        "Object",
        [],
        False,
        [#("dynamic", jr.JNull), #("fields", jr.JNull), #("removed", jr.JNull)],
        [],
        [
            jr.Method("reset_0", [], False, c1_m4__reset), 
            jr.Method("field_2", ["Object", "String"], False, c1_m5__field), 
            jr.Method("get_2", ["Object", "String"], False, c1_m6__get), 
            jr.Method("has_2", ["Object", "String"], False, c1_m7__has), 
            jr.Method("convert_2", ["Class", "Object"], True, c1_m8__convert), 
            jr.Method("set_3", ["Object", "String", "Object"], False, c1_m9__set), 
            jr.Method("putDynamic_3", ["Object", "String", "Object"], False, c1_m10__putdynamic), 
            jr.Method("appendAll_3", ["Object", "String", "String"], False, c1_m11__appendall), 
            jr.Method("reorder_3", ["Object", "String", "boolean"], False, c1_m12__reorder), 
            jr.Method("pushString_3", ["Object", "String", "String"], False, c1_m13__pushstring), 
            jr.Method("removeChild_3", ["Object", "String", "String"], False, c1_m14__removechild), 
            jr.Method("childKeys_2", ["Object", "String"], False, c1_m15__childkeys), 
            jr.Method("structureKeys_2", ["Object", "StringArr"], False, c1_m16__structurekeys), 
            jr.Method("count_2", ["Object", "String"], False, c1_m17__count), 
            jr.Method("removeAt_3", ["Object", "String", "int"], False, c1_m18__removeat), 
            jr.Method("resize_5", ["Object", "String", "int", "double", "boolean"], False, c1_m19__resize), 
            jr.Method("collect_3", ["Object", "String", "ArrayList"], False, c1_m20__collect), 
            jr.Method("collectList_2", ["BasicArrayList", "ArrayList"], False, c1_m21__collectlist), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

