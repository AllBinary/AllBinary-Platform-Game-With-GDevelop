// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GDExtensionExpression

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "result", jr.JInt(0))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m6__processextensionparams(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_objects, l_ints, l_longs, l_floats] = jargs
    jr.method(fn() {
            let l_frame = jr.new("GDExtensionExpression$Frame", [jr.call_static("GDSceneGlobals", "current_0", []), jr.get_field(this, "game"), jr.get_field(this, "registry")])
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_objects, jr.JNull)) { True -> jr.gt(jr.alen(l_objects), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.aget(l_objects, jr.JInt(0)), "HashMap") False -> jr.JBool(False) }) {
            True -> {
            jr.for_each_simple(jr.call(jr.aget(l_objects, jr.JInt(0)), "entrySet_0", []), fn(l_entry) { {
                case jr.truth(jr.instance_of(jr.call(l_entry, "getValue_0", []), "GDGameLayer")) {
                    True -> {
                    jr.call(l_frame, "bind_2", [jr.call_static("String", "valueOf_1", [jr.call(l_entry, "getKey_0", [])]), jr.call(l_entry, "getValue_0", [])])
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
            {
            let l_i = jr.cell(jr.as_i(jr.JInt(1)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(jr.get_field(this, "names"))) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_objects, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_objects)) False -> jr.JBool(False) }) { True -> jr.ne(jr.aget(l_objects, jr.get(l_i)), jr.JNull) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_frame, "bind_2", [jr.aget(jr.get_field(this, "names"), jr.get(l_i)), jr.aget(l_objects, jr.get(l_i))])
                Nil
            }
                False -> case jr.truth(case jr.truth(jr.ne(l_ints, jr.JNull)) { True -> jr.lt(jr.get(l_i), jr.alen(l_ints)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(l_frame, "bind_2", [jr.aget(jr.get_field(this, "names"), jr.get(l_i)), jr.aget(l_ints, jr.get(l_i))])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        })
            Nil
        }
            jr.try_catch(fn() {
            case jr.truth(case jr.truth(case jr.truth(jr.ne(l_objects, jr.JNull)) { True -> jr.gt(jr.alen(l_objects), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.aget(l_objects, jr.JInt(0)), "StringArrArr") False -> jr.JBool(False) }) {
                True -> {
                jr.for_each_simple(jr.aget(l_objects, jr.JInt(0)), fn(l_entry) { {
                    jr.call(l_frame, "defaultValue_3", [jr.aget(l_entry, jr.JInt(0)), jr.aget(l_entry, jr.JInt(1)), jr.aget(l_entry, jr.JInt(2))])
                    Nil
                } })
                Nil
            }
                False -> Nil
            }
            jr.call(this, "evaluate_1", [l_frame])
            jr.set_field(this, "result", case jr.truth(jr.get_field(l_frame, "hasReturn")) { True -> jr.get_field(l_frame, "returned") False -> jr.call_static("Double", "valueOf_1", [jr.get_field(l_frame, "result")]) })
            jr.ret(jr.JBool(True))
            Nil
        }, [#(["Exception"], fn(l_problem) { {
            jr.throw(jr.new("IllegalStateException", [l_problem]))
            Nil
        } })], fn() { Nil })
        jr.JNull
    })
}

fn c1_m7__applyto(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_caller, l_layer, l_defaults] = jargs
        let l_args = jr.new_array("L", 1, [jr.alen(jr.get_field(this, "names"))])
        jr.aset(l_args, jr.JInt(0), l_defaults)
        jr.aset(l_args, jr.JInt(1), l_layer)
        jr.aset(l_args, jr.JInt(2), jr.call(l_caller, "p_1", [jr.JInt(1)]))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(3)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_args)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_argument = jr.call(l_caller, "p_1", [jr.sub(jr.get(l_i), jr.JInt(1))])
            case jr.truth(jr.call(this, "numericParameter_1", [jr.get(l_i)])) {
                True -> {
                jr.aset(l_args, jr.get(l_i), jr.call_static("Double", "valueOf_1", [jr.call(l_caller, "n_1", [jr.sub(jr.get(l_i), jr.JInt(1))])]))
                Nil
            }
                False -> {
                jr.aset(l_args, jr.get(l_i), l_argument)
                Nil
            }
            }
            Nil
        })
            Nil
        }
        jr.call(this, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
    jr.JNull
}

fn c1_m8__processbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_params, l_types, l_index, l_picks, l_factories] = jargs
    let l_index = jr.as_i(l_index)
        let l_frame = jr.new("GDExtensionExpression$Frame", [l_scene, jr.get_field(this, "game"), jr.get_field(this, "registry")])
        let l_layers = jr.new("ArrayList", [])
        jr.set_field(l_frame, "context", l_picks)
        jr.call(l_frame, "collect_2", [jr.aget(l_params, jr.JInt(0)), l_layers])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(case jr.truth(jr.ge(l_index, jr.JInt(0))) { True -> jr.ne(jr.get(l_i), l_index) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.gt(jr.alen(l_picks), jr.JInt(0))) { True -> jr.not(jr.call_static("GDExtensionExpression", "contains_2", [l_picks, l_layer])) False -> jr.JBool(False) }) { True -> jr.call_static("GDExtensionExpression", "hasSelection_2", [l_picks, l_layers]) False -> jr.JBool(False) }) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_args = jr.new_array("L", 1, [jr.alen(jr.get_field(this, "names"))])
            jr.aset(l_args, jr.JInt(1), l_layer)
            {
                let l_p = jr.cell(jr.as_i(jr.JInt(1)))
                jr.for_simple(fn() { case jr.truth(jr.lt(jr.get(l_p), jr.alen(l_types))) { True -> jr.lt(jr.get(l_p), jr.alen(l_params)) False -> jr.JBool(False) } }, fn() { jr.incr(fn() { jr.get(l_p) }, fn(jv) { jr.set(l_p, jv) }, 1, True) Nil }, fn() {
                case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("objectListOrEmptyIfJustDeclared"), "equals_1", [jr.aget(l_types, jr.get(l_p))])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("objectList"), "equals_1", [jr.aget(l_types, jr.get(l_p))]) }) { True -> jr.gt(jr.alen(l_factories), jr.JInt(0)) False -> jr.JBool(False) }) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.get(l_p), jr.JInt(1)), jr.aget(l_factories, jr.JInt(0)))
                    Nil
                }
                    False -> case jr.truth(jr.call(jr.JStr("expression"), "equals_1", [jr.aget(l_types, jr.get(l_p))])) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.get(l_p), jr.JInt(1)), jr.call_static("Double", "valueOf_1", [jr.call(l_frame, "number_1", [jr.aget(l_params, jr.get(l_p))])]))
                    Nil
                }
                    False -> {
                    jr.aset(l_args, jr.add(jr.get(l_p), jr.JInt(1)), jr.call(l_frame, "text_1", [jr.aget(l_params, jr.get(l_p))]))
                    Nil
                }
                }
                }
                Nil
            })
                Nil
            }
            case jr.truth(case jr.truth(case jr.truth(jr.eq(jr.alen(l_args), jr.add(jr.alen(l_types), jr.JInt(2)))) { True -> jr.call(jr.JStr("Value"), "equals_1", [jr.aget(jr.get_field(this, "names"), jr.sub(jr.alen(jr.get_field(this, "names")), jr.JInt(1)))]) False -> jr.JBool(False) }) { True -> jr.gt(jr.alen(l_params), jr.alen(l_types)) False -> jr.JBool(False) }) {
                True -> {
                let l_value_index = jr.as_i(case jr.truth(jr.call(jr.JStr("="), "equals_1", [jr.aget(l_params, jr.sub(jr.alen(l_types), jr.JInt(1)))])) { True -> jr.alen(l_types) False -> jr.add(jr.alen(l_types), jr.JInt(1)) })
                case jr.truth(jr.lt(l_value_index, jr.alen(l_params))) {
                    True -> {
                    jr.aset(l_args, jr.sub(jr.alen(l_args), jr.JInt(1)), jr.call(l_frame, "number_1", [jr.aget(l_params, l_value_index)]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call(this, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
            Nil
        })
            Nil
        }
    jr.JBool(True)
}

fn c1_m9__contains(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picks, l_layer] = jargs
    jr.method(fn() {
            jr.for_each_simple(l_picks, fn(l_picked) { {
            case jr.truth(jr.eq(l_picked, l_layer)) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m10__hasselection(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_picks, l_layers] = jargs
    jr.method(fn() {
            jr.for_each_simple(l_picks, fn(l_picked) { {
            case jr.truth(jr.call(l_layers, "contains_1", [l_picked])) {
                True -> {
                jr.ret(jr.JBool(True))
                Nil
            }
                False -> Nil
            }
            Nil
        } })
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m11__initializebehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_behavior, l_defaults] = jargs
        let l_variables = jr.get_field(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "variables")
        let l_initialized = jr.concat(jr.concat(jr.JStr("__behavior."), l_behavior), jr.JStr(".__initialized"))
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(l_variables, "has_2", [jr.get_field(l_layer, "gdObject"), l_initialized])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_parameters = jr.array_of("L", [l_defaults, l_layer, l_behavior])
            jr.call(this, "processExtensionParams_4", [l_parameters, jr.new_array("I", 1, [jr.JInt(3)]), jr.new_array("J", 1, [jr.JInt(3)]), jr.new_array("F", 1, [jr.JInt(3)])])
            jr.call(l_variables, "set_3", [jr.get_field(l_layer, "gdObject"), l_initialized, jr.JBool(True)])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m12__stepbehavior(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_layers, l_behavior, l_defaults] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(l_layers, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(l_layers, "get_1", [jr.get(l_i)])
            case jr.truth(jr.not(jr.call(jr.get_field(jr.call_static("GDSceneGlobals", "current_0", []), "instructions"), "enabled_2", [l_layer, l_behavior]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_parameters = jr.array_of("L", [l_defaults, l_layer, l_behavior])
            jr.call(this, "processExtensionParams_4", [l_parameters, jr.new_array("I", 1, [jr.JInt(3)]), jr.new_array("J", 1, [jr.JInt(3)]), jr.new_array("F", 1, [jr.JInt(3)])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m13__operatorgetter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JStr("")
}

fn c1_m14__numericparameter(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_position] = jargs
    let l_position = jr.as_i(l_position)
    jr.JBool(False)
}

fn c1_m15__evaluate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_frame] = jargs
        jr.throw(jr.new("UnsupportedOperationException", [jr.JStr("Missing expression body")]))
    jr.JNull
}

fn c1_m16__getreturnvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "result")
}

fn c1_jinit5(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_id, l_game, l_registry, l_names] = jargs
    let l_id = jr.as_i(l_id)
        jr.super_init("GDNode", this, [l_id])
        c1_jfields(this)
        jr.set_field(this, "game", l_game)
        jr.set_field(this, "names", l_names)
        jr.set_field(this, "registry", l_registry)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDExtensionExpression",
        "org.allbinary.game.canvas.GDExtensionExpression",
        "GDNode",
        [],
        False,
        [#("game", jr.JNull), #("registry", jr.JNull), #("names", jr.JNull), #("result", jr.JNull)],
        [],
        [
            jr.Method("processExtensionParams_4", ["ObjectArr", "intArr", "longArr", "floatArr"], False, c1_m6__processextensionparams), 
            jr.Method("applyTo_3", ["GDInstruction", "GDGameLayer", "StringArrArr"], False, c1_m7__applyto), 
            jr.Method("processBehavior_6", ["GDSceneGlobals", "StringArr", "StringArr", "int", "GDGameLayerArr", "GDExtensionObjectListArr"], False, c1_m8__processbehavior), 
            jr.Method("contains_2", ["GDGameLayerArr", "GDGameLayer"], True, c1_m9__contains), 
            jr.Method("hasSelection_2", ["GDGameLayerArr", "ArrayList"], True, c1_m10__hasselection), 
            jr.Method("initializeBehavior_3", ["BasicArrayList", "String", "StringArrArr"], False, c1_m11__initializebehavior), 
            jr.Method("stepBehavior_3", ["BasicArrayList", "String", "StringArrArr"], False, c1_m12__stepbehavior), 
            jr.Method("operatorGetter_0", [], False, c1_m13__operatorgetter), 
            jr.Method("numericParameter_1", ["int"], False, c1_m14__numericparameter), 
            jr.Method("evaluate_1", ["GDExtensionExpression$Frame"], False, c1_m15__evaluate), 
            jr.Method("getReturnValue_0", [], False, c1_m16__getreturnvalue), 
            jr.Method("jinit_4", ["int", "GDGlobals", "Object", "StringArr"], False, c1_jinit5)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDExtensionExpression$Frame

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "groups", jr.new("HashMap", []))
    jr.set_field(this, "factories", jr.new("HashMap", []))
    jr.set_field(this, "returned", jr.JInt(0))
    jr.set_field(this, "extension", jr.JStr(""))
    jr.set_field(this, "behaviorType", jr.JStr(""))
    jr.set_field(this, "opacity", jr.as_i(jr.JInt(255)))
    jr.set_field(this, "outlineOpacity", jr.as_i(jr.JInt(255)))
    jr.set_field(this, "fillColor", jr.JStr("255;255;255"))
    jr.set_field(this, "outlineColor", jr.JStr("0;0;0"))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__cancontinue(this: jr.V, jargs: List(jr.V)) -> jr.V {
            case jr.truth(jr.gt(jr.incr(fn() { jr.get_field(this, "iterationCount") }, fn(jv) { jr.set_field(this, "iterationCount", jv) }, 1, False), jr.JInt(1000000))) {
                True -> {
                jr.throw(jr.new("IllegalStateException", [jr.JStr("Extension loop did not finish")]))
                Nil
            }
                False -> Nil
            }
    jr.JBool(True)
}

fn c2_m5__repetitions(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
    jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(0), jr.to_i(jr.call(this, "number_1", [l_expression]))]))
}

fn c2_m6__indexedpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path] = jargs
    jr.method(fn() {
                let l_start = jr.cell(jr.as_i(jr.call(l_path, "indexOf_1", [jr.JChar(91)])))
                case jr.truth(jr.lt(jr.get(l_start), jr.JInt(0))) {
                True -> {
                jr.ret(l_path)
                Nil
            }
                False -> Nil
            }
                let l_result = jr.new("StringBuilder", [jr.call(l_path, "substring_2", [jr.JInt(0), jr.get(l_start)])])
                jr.while_simple(fn() { jr.ge(jr.get(l_start), jr.JInt(0)) }, fn() {
                let l_end = jr.as_i(jr.call(l_path, "indexOf_2", [jr.JChar(93), jr.add(jr.get(l_start), jr.JInt(1))]))
                case jr.truth(jr.lt(l_end, jr.JInt(0))) {
                    True -> {
                    jr.throw(jr.new("IllegalArgumentException", [l_path]))
                    Nil
                }
                    False -> Nil
                }
                let l_key = jr.call(l_path, "substring_2", [jr.add(jr.get(l_start), jr.JInt(1)), l_end])
                case jr.truth(jr.call(l_key, "contains_1", [jr.JStr("GetArgumentAsString(")])) {
                    True -> {
                    jr.call(jr.call(l_result, "append_1", [jr.JChar(46)]), "append_1", [jr.call(this, "text_1", [l_key])])
                    Nil
                }
                    False -> case jr.truth(jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_key]), "String")) {
                    True -> {
                    jr.call(jr.call(l_result, "append_1", [jr.JChar(46)]), "append_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_key])])
                    Nil
                }
                    False -> {
                    jr.call(jr.call(l_result, "append_1", [jr.JChar(46)]), "append_1", [jr.to_i(jr.call(this, "number_1", [l_key]))])
                    Nil
                }
                }
                }
                jr.set(l_start, jr.as_i(jr.call(l_path, "indexOf_2", [jr.JChar(91), jr.add(l_end, jr.JInt(1))])))
                jr.call(l_result, "append_3", [l_path, jr.add(l_end, jr.JInt(1)), case jr.truth(jr.lt(jr.get(l_start), jr.JInt(0))) { True -> jr.call(l_path, "length_0", []) False -> jr.get(l_start) }])
                Nil
            })
                jr.ret(jr.call(l_result, "toString_0", []))
        jr.JNull
    })
}

fn c2_m13__bind(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_value] = jargs
    jr.method(fn() {
                let l_layers = jr.new("ArrayList", [])
                case jr.truth(jr.instance_of(l_value, "GDExtensionObjectList")) {
                True -> {
                let l_factory = l_value
                jr.call(jr.get_field(this, "factories"), "put_2", [l_name, l_factory])
                jr.call(this, "bind_2", [l_name, jr.get_field(l_factory, "instances")])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.instance_of(l_value, "BasicArrayList")) {
                True -> {
                let l_group = l_value
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_group, "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.call(l_layers, "add_1", [jr.call(l_group, "get_1", [jr.get(l_i)])])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> case jr.truth(jr.instance_of(l_value, "GDGameLayerArr")) {
                True -> {
                jr.for_each_simple(l_value, fn(l_layer) { {
                    case jr.truth(jr.ne(l_layer, jr.JNull)) {
                        True -> {
                        jr.call(l_layers, "add_1", [l_layer])
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.instance_of(l_value, "GDGameLayer")) {
                True -> {
                jr.call(l_layers, "add_1", [l_value])
                Nil
            }
                False -> {
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "put_2", [l_name, l_value])
                jr.ret(jr.JNull)
                Nil
            }
            }
            }
            }
                jr.call(jr.get_field(this, "groups"), "put_2", [l_name, l_layers])
                case jr.truth(jr.not(jr.call(l_layers, "isEmpty_0", []))) {
                True -> {
                jr.call(this, "select_2", [l_name, jr.call(l_layers, "get_1", [jr.JInt(0)])])
                Nil
            }
                False -> Nil
            }
        jr.JNull
    })
}

fn c2_m14__layers(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
            case jr.truth(jr.not(jr.call(jr.get_field(this, "groups"), "containsKey_1", [l_name]))) {
                True -> {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("No object argument "), l_name)]))
                Nil
            }
                False -> Nil
            }
    jr.call(jr.get_field(this, "groups"), "get_1", [l_name])
}

fn c2_m15__snapshot(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
    jr.new("ArrayList", [jr.call(this, "layers_1", [l_name])])
}

fn c2_m16__select(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_layer] = jargs
            jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "put_2", [l_name, l_layer])
    jr.JNull
}

fn c2_m17__collect(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_list] = jargs
            case jr.truth(jr.call(jr.get_field(this, "groups"), "containsKey_1", [l_name])) {
                True -> {
                jr.call(l_list, "clear_0", [])
                case jr.truth(jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_name]), "GDGameLayer")) {
                    True -> {
                    jr.call(l_list, "add_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_name])])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> {
                jr.call_super("GDInstructionOperands", this, "collect_2", [l_name, l_list])
                Nil
            }
            }
    jr.JNull
}

fn c2_m18__countinstances(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_picked] = jargs
    jr.method(fn() {
                case jr.truth(jr.call(jr.get_field(this, "groups"), "containsKey_1", [l_name])) {
                True -> {
                jr.ret(jr.as_i(jr.call(jr.call(jr.get_field(this, "groups"), "get_1", [l_name]), "size_0", [])))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.as_i(jr.call_super("GDInstructionOperands", this, "countInstances_2", [l_name, l_picked])))
        jr.JNull
    })
}

fn c2_m19__childkeys(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source] = jargs
            let l_keys = jr.new("ArrayList", [])
            let l_container = jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), l_source])
            case jr.truth(jr.instance_of(l_container, "Map")) {
                True -> {
                jr.for_each_simple(jr.call(l_container, "keySet_0", []), fn(l_key) { {
                    jr.call(l_keys, "add_1", [jr.call_static("String", "valueOf_1", [l_key])])
                    Nil
                } })
                Nil
            }
                False -> case jr.truth(jr.call(jr.call(l_container, "getClass_0", []), "isArray_0", [])) {
                True -> {
                {
                    let l_i = jr.cell(jr.as_i(jr.JInt(0)))
                    jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call_static("Array", "getLength_1", [l_container])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                    jr.call(l_keys, "add_1", [jr.call_static("Integer", "toString_1", [jr.get(l_i)])])
                    Nil
                })
                    Nil
                }
                Nil
            }
                False -> Nil
            }
            }
    l_keys
}

fn c2_m20__bindchild(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source, l_key, l_key_name, l_value_name] = jargs
            let l_container = jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), l_source])
            let l_child = case jr.truth(jr.instance_of(l_container, "Map")) { True -> jr.call(l_container, "get_1", [l_key]) False -> jr.call_static("Array", "get_2", [l_container, jr.call_static("Integer", "parseInt_1", [l_key])]) }
            case jr.truth(jr.not(jr.call(l_key_name, "isEmpty_0", []))) {
                True -> {
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "put_2", [l_key_name, l_key])
                Nil
            }
                False -> Nil
            }
            case jr.truth(jr.not(jr.call(l_value_name, "isEmpty_0", []))) {
                True -> {
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "put_2", [l_value_name, l_child])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_m21__animateclones(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                let l_source = jr.call(this, "target_1", [jr.JStr("Object")])
                case jr.truth(jr.call(l_source, "isDestroyed_0", [])) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_shadows = jr.cell(jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "shadows"), "get_1", [l_source]))
                case jr.truth(jr.eq(jr.get(l_shadows), jr.JNull)) {
                True -> {
                jr.set(l_shadows, jr.new("GDShadowClones", [l_source]))
                jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "shadows"), "put_2", [l_source, jr.get(l_shadows)])
                Nil
            }
                False -> Nil
            }
                jr.call(jr.get(l_shadows), "animate_14", [jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), jr.call(jr.get_field(this, "factories"), "get_1", [jr.JStr("Clone")]), jr.to_i(jr.call(this, "number_1", [jr.JStr("ClonesCount")])), jr.to_i(jr.call(this, "number_1", [jr.JStr("FramesGap")])), jr.call(this, "number_1", [jr.JStr("OpacityStart")]), jr.call(this, "number_1", [jr.JStr("OpacityEnd")]), jr.call(this, "number_1", [jr.JStr("ScaleEnd")]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchScaleX")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchScaleY")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchAngle")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchAnimation")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchAnimationFrame")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchHorizontalFlip")])]), jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.JStr("MatchVerticalFlip")])])])
        jr.JNull
    })
}

fn c2_m22__snappointygrid(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
                let l_width = jr.as_d(jr.call(this, "number_1", [jr.JStr("CellWidth")]))
                let l_height = jr.as_d(jr.call(this, "number_1", [jr.JStr("CellHeight")]))
                case jr.truth(case jr.truth(jr.le(l_width, jr.JDouble(0.0))) { True -> jr.JBool(True) False -> jr.le(l_height, jr.JDouble(0.0)) }) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_offset_x = jr.as_d(jr.call(this, "number_1", [jr.JStr("OffsetX")]))
                let l_offset_y = jr.as_d(jr.call(this, "number_1", [jr.JStr("OffsetY")]))
                jr.for_each_simple(jr.call(this, "layers_1", [jr.JStr("Object")]), fn(l_layer) { {
                let l_z = jr.as_d(jr.div(jr.mul(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "Y_0", [])), l_offset_y), jr.JDouble(4.0)), jr.mul(jr.JDouble(3.0), l_height)))
                let l_x = jr.as_d(jr.sub(jr.div(jr.sub(jr.to_d(jr.call(jr.get_field(l_layer, "gdObject"), "X_0", [])), l_offset_x), l_width), jr.mul(jr.JDouble(0.5), l_z)))
                let l_y = jr.as_d(jr.sub(jr.neg(l_x), l_z))
                let l_column = jr.cell(jr.as_d(jr.call_static("Math", "floor_1", [jr.add(l_x, jr.JDouble(0.5))])))
                let l_row = jr.cell(jr.as_d(jr.call_static("Math", "floor_1", [jr.add(l_z, jr.JDouble(0.5))])))
                let l_diagonal = jr.as_d(jr.call_static("Math", "floor_1", [jr.add(l_y, jr.JDouble(0.5))]))
                let l_dx = jr.as_d(jr.call_static("Math", "abs_1", [jr.sub(jr.get(l_column), l_x)]))
                let l_dy = jr.as_d(jr.call_static("Math", "abs_1", [jr.sub(l_diagonal, l_y)]))
                let l_dz = jr.as_d(jr.call_static("Math", "abs_1", [jr.sub(jr.get(l_row), l_z)]))
                case jr.truth(case jr.truth(jr.gt(l_dx, l_dy)) { True -> jr.gt(l_dx, l_dz) False -> jr.JBool(False) }) {
                    True -> {
                    jr.set(l_column, jr.as_d(jr.sub(jr.neg(l_diagonal), jr.get(l_row))))
                    Nil
                }
                    False -> case jr.truth(jr.le(l_dy, l_dz)) {
                    True -> {
                    jr.set(l_row, jr.as_d(jr.sub(jr.neg(jr.get(l_column)), l_diagonal)))
                    Nil
                }
                    False -> Nil
                }
                }
                let l_px = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(jr.add(jr.get(l_column), jr.mul(jr.get(l_row), jr.JDouble(0.5))), l_width), l_offset_x)])))
                let l_py = jr.as_i(jr.to_i(jr.call_static("Math", "round_1", [jr.add(jr.mul(jr.mul(jr.get(l_row), jr.JDouble(0.75)), l_height), l_offset_y)])))
                jr.call(l_layer, "setPosition_3", [l_px, l_py, jr.call(l_layer, "getZP_0", [])])
                jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
                Nil
            } })
        jr.JNull
    })
}

fn c2_m23__setnoisefrequency(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_name = jr.concat(jr.concat(jr.get_field(this, "extension"), jr.JStr("/")), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Name")]))
            jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "noiseFrequencies"), "put_2", [l_name, jr.call_static("Double", "parseDouble_1", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Frequency")])])])])
    jr.JNull
}

fn c2_m24__readnoisefrequency(this: jr.V, jargs: List(jr.V)) -> jr.V {
            let l_name = jr.concat(jr.concat(jr.get_field(this, "extension"), jr.JStr("/")), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Name")]))
            jr.set_field(this, "result", jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "noiseFrequencies"), "getOrDefault_2", [l_name, jr.JDouble(0.0)]))
    jr.JNull
}

fn c2_m25__assign(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_path, l_op, l_source] = jargs
            jr.call(this, "assign_4", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.call(this, "indexedPath_1", [l_path]), l_op, l_source])
    jr.JNull
}

fn c2_m26__assign(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner, l_path, l_op, l_source] = jargs
    jr.method(fn() {
                let l_right = jr.as_d(jr.call(this, "number_1", [l_source]))
                case jr.truth(jr.call(jr.JStr("="), "equals_1", [l_op])) {
                True -> {
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, l_right])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_left = jr.as_d(case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [l_owner, l_path])) { True -> jr.call(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [l_owner, l_path]), "doubleValue_0", []) False -> jr.JInt(0) })
                {
            jr.switch(l_op, [
            #(False, [jr.JStr("+")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, jr.add(l_left, l_right)])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("-")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, jr.sub(l_left, l_right)])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("*")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, jr.mul(l_left, l_right)])
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("/")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, jr.div(l_left, l_right)])
                    jr.brk("")
                Nil
            }),
            #(True, [], fn() {
                    jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Assignment "), l_op)]))
                Nil
            })])
            Nil
            }
        jr.JNull
    })
}

fn c2_m27__firststep(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_event] = jargs
    jr.method(fn() {
                let l_layer = jr.call(this, "target_1", [jr.JStr("Object")])
                let l_key = jr.call(this, "propertyPath_2", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Behavior")])]), jr.concat(jr.JStr("firstStep"), l_event)])
                case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(l_layer, "gdObject"), l_key])) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(l_layer, "gdObject"), l_key, jr.JBool(True)])
                jr.ret(jr.JBool(True))
        jr.JNull
    })
}

fn c2_m28__timerseconds(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_params] = jargs
    jr.as_d(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "objectSeconds_2", [jr.call(this, "target_1", [jr.aget(l_params, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_params, jr.JInt(1))])]))
}

fn c2_m29__dispatch(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_parameters] = jargs
            let l_function = jr.call(jr.get_field(jr.outer(this, 1), "game"), "extensionNode_2", [jr.concat(jr.call(l_type, "replace_2", [jr.JStr("::"), jr.JStr("__")]), jr.JStr("GDNode")), jr.get_field(this, "registry")])
            let l_caller_slot = case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_function, "GDExtensionExpression")) { True -> jr.eq(jr.call(l_type, "indexOf_1", [jr.JStr("::")]), jr.call(l_type, "lastIndexOf_1", [jr.JStr("::")])) False -> jr.JBool(False) }) { True -> jr.gt(jr.alen(l_parameters), jr.alen(jr.get_field(l_function, "names"))) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(0))]), "GDGameLayer") False -> jr.JBool(False) }
            let l_start = jr.as_i(case jr.truth(case jr.truth(jr.gt(jr.alen(l_parameters), jr.JInt(0))) { True -> case jr.truth(jr.call(jr.aget(l_parameters, jr.JInt(0)), "isEmpty_0", [])) { True -> jr.JBool(True) False -> l_caller_slot } False -> jr.JBool(False) }) { True -> jr.JInt(1) False -> jr.JInt(0) })
            let l_args = jr.new_array("L", 1, [jr.add(jr.alen(l_parameters), jr.JInt(1))])
            {
                let l_i = jr.cell(jr.as_i(l_start))
                jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.alen(l_parameters)) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
                let l_token = jr.aget(l_parameters, jr.get(l_i))
                let l_dot = jr.as_i(jr.call(l_token, "indexOf_1", [jr.JChar(46)]))
                case jr.truth(jr.call(jr.get_field(this, "factories"), "containsKey_1", [l_token])) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(jr.get_field(this, "factories"), "get_1", [l_token]))
                    Nil
                }
                    False -> case jr.truth(case jr.truth(jr.gt(l_dot, jr.JInt(0))) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.call(l_token, "substring_2", [jr.JInt(0), l_dot])]), "Map") False -> jr.JBool(False) }) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.call(l_token, "substring_2", [jr.JInt(0), l_dot])]), jr.call(l_token, "substring_1", [jr.add(l_dot, jr.JInt(1))])]))
                    Nil
                }
                    False -> case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [l_token])) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_token]))
                    Nil
                }
                    False -> case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_function, "GDExtensionExpression")) { True -> jr.call(l_function, "numericParameter_1", [jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1))]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_token, "isEmpty_0", [])) False -> jr.JBool(False) }) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(this, "number_1", [l_token]))
                    Nil
                }
                    False -> case jr.truth(jr.call(l_token, "contains_1", [jr.JStr("::")])) {
                    True -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(this, "property_1", [jr.call(l_token, "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")])]))
                    Nil
                }
                    False -> {
                    jr.aset(l_args, jr.add(jr.sub(jr.get(l_i), l_start), jr.JInt(1)), jr.call(this, "text_1", [l_token]))
                    Nil
                }
                }
                }
                }
                }
                }
                Nil
            })
                Nil
            }
            case jr.truth(jr.instance_of(l_function, "GDExtensionExpression")) {
                True -> {
                let l_action = l_function
                let l_getter_name = jr.call(l_action, "operatorGetter_0", [])
                case jr.truth(case jr.truth(case jr.truth(jr.not(jr.call(l_getter_name, "isEmpty_0", []))) { True -> jr.gt(jr.alen(l_args), jr.JInt(2)) False -> jr.JBool(False) }) { True -> jr.ge(jr.alen(l_parameters), jr.add(l_start, jr.JInt(2))) False -> jr.JBool(False) }) {
                    True -> {
                    let l_operator = jr.aget(l_parameters, l_start)
                    let l_operand = jr.as_d(jr.call(this, "number_1", [jr.aget(l_parameters, jr.add(l_start, jr.JInt(1)))]))
                    let l_target = jr.as_i(jr.sub(jr.alen(jr.get_field(l_action, "names")), jr.JInt(1)))
                    jr.call_static("System", "arraycopy_5", [l_args, jr.JInt(3), l_args, jr.JInt(1), jr.sub(l_target, jr.JInt(1))])
                    let l_value = jr.cell(jr.as_d(l_operand))
                    case jr.truth(jr.not(jr.call(jr.JStr("="), "equals_1", [l_operator]))) {
                        True -> {
                        let l_getter = jr.call(jr.get_field(jr.outer(this, 1), "game"), "extensionNode_2", [l_getter_name, jr.get_field(this, "registry")])
                        jr.call(l_getter, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
                        let l_previous = jr.as_d(jr.call(jr.call(l_getter, "getReturnValue_0", []), "doubleValue_0", []))
                        {
                        jr.switch(l_operator, [
                        #(False, [jr.JStr("+")], fn() {
                                jr.set(l_value, jr.as_d(jr.add(l_previous, l_operand)))
                                jr.brk("")
                            Nil
                        }),
                        #(False, [jr.JStr("-")], fn() {
                                jr.set(l_value, jr.as_d(jr.sub(l_previous, l_operand)))
                                jr.brk("")
                            Nil
                        }),
                        #(False, [jr.JStr("*")], fn() {
                                jr.set(l_value, jr.as_d(jr.mul(l_previous, l_operand)))
                                jr.brk("")
                            Nil
                        }),
                        #(False, [jr.JStr("/")], fn() {
                                jr.set(l_value, jr.as_d(jr.div(l_previous, l_operand)))
                                jr.brk("")
                            Nil
                        }),
                        #(True, [], fn() {
                                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Unsupported operator "), l_operator)]))
                            Nil
                        })])
                        Nil
                        }
                        Nil
                    }
                        False -> Nil
                    }
                    jr.aset(l_args, l_target, jr.get(l_value))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
            jr.call(l_function, "processExtensionParams_4", [l_args, jr.new_array("I", 1, [jr.alen(l_args)]), jr.new_array("J", 1, [jr.alen(l_args)]), jr.new_array("F", 1, [jr.alen(l_args)])])
    jr.call(l_function, "getReturnValue_0", [])
}

fn c2_m30__condition(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_inverted, l_parameters] = jargs
    jr.method(fn() {
                case jr.truth(jr.get_field(this, "receiverDeleted")) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "startsWith_1", [jr.JStr("PlayingCard::PlayingCard::Check")])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call_inherited(this, "GDExtensionExpression$Frame", "checkCard_4", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), l_type, jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(1))])]), jr.aget(l_parameters, jr.JInt(2))])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("GlobalVolume"), "equals_1", [l_type])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_field(jr.outer(this, 1), "game"), "masterVolume_0", []), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenChecked"), "equals_1", [l_type])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::HasJustBeenUnchecked"), "equals_1", [l_type]) }) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "justSwitched_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(l_type, "endsWith_1", [jr.JStr("BeenChecked")])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("SpriteToggleSwitch::SpriteToggleSwitch::IsHovered"), "equals_1", [l_type])) {
                True -> {
                let l_button = jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])
                jr.ret(jr.ne(l_inverted, case jr.truth(jr.call(l_button, "isVisible_0", [])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "hovered_3", [l_button, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseY_0", [])]) False -> jr.JBool(False) }))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("ObjectTimer"), "equals_1", [l_type])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.gt(jr.call(this, "timerSeconds_1", [l_parameters]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]))))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("CompareObjectTimer"), "equals_1", [l_type])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(this, "timerSeconds_1", [l_parameters]), jr.aget(l_parameters, jr.JInt(2)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])))
                Nil
            }
                False -> Nil
            }
                {
                    let l_layer = jr.cell(jr.JNull)
                    let l_path = jr.cell(jr.JNull)
                    let l_current = jr.cell(jr.JNull)
                    let l_numeric_text = jr.cell(jr.JNull)
                    let l_number = jr.cell(jr.JDouble(0.0))
                    let l_argument = jr.cell(jr.JNull)
                    let l_dx = jr.cell(jr.JDouble(0.0))
                    let l_dy = jr.cell(jr.JDouble(0.0))
                    let l_flag = jr.cell(jr.JNull)
                    let l_position = jr.cell(jr.JDouble(0.0))
            jr.switch(l_type, [
            #(False, [jr.JStr("VarGlobal")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call_inherited(this, "GDExtensionExpression$Frame", "numericVariable_2", [jr.get_field(jr.outer(this, 1), "game"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))])]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("NumberVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BuiltinCommonInstructions::CompareNumbers")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("BehaviorActivated")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "enabled_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(1))])])])))
                Nil
            }),
            #(False, [jr.JStr("Speed")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Vitesse")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "eventForces"), "speed_1", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("MouseButtonPressed")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "pointerDown_0", [])))
                Nil
            }),
            #(False, [jr.JStr("IsCursorOnObject")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "hovered_3", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseY_0", [])])))
                Nil
            }),
            #(False, [jr.JStr("CompareObjectText")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TextObject::String")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "Text_0", []), "compareTo_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))])]), jr.aget(l_parameters, jr.JInt(1)), jr.JInt(0)])))
                Nil
            }),
            #(False, [jr.JStr("VarObjet")], fn() {
                    jr.set(l_layer, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_path, jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(1))]))
                    jr.set(l_current, case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.get(l_path)])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.get(l_layer), "gdObject"), jr.get(l_path)]) False -> jr.JInt(0) })
                    jr.set(l_numeric_text, jr.call(jr.call_static("String", "valueOf_1", [jr.get(l_current)]), "trim_0", []))
                    jr.set(l_number, jr.as_d(case jr.truth(jr.call(jr.get(l_numeric_text), "isEmpty_0", [])) { True -> jr.JInt(0) False -> jr.call_static("Double", "parseDouble_1", [jr.get(l_numeric_text)]) }))
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.get(l_number), jr.aget(l_parameters, jr.JInt(2)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])))
                Nil
            }),
            #(False, [jr.JStr("VariableChildExists2")], fn() {
                    case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("BooleanVariable")], fn() {
                    case jr.truth(jr.call(jr.aget(l_parameters, jr.JInt(0)), "contains_1", [jr.JStr("[")])) {
                        True -> {
                        jr.ret(jr.ne(l_inverted, jr.eq(jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))])])]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))]))))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        jr.ret(jr.ne(l_inverted, jr.eq(jr.call(this, "truth_1", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(0))])])]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))]))))
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        jr.ret(jr.ne(l_inverted, jr.eq(jr.call(jr.JBool(True), "equals_1", [jr.call(this, "behaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))]))))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("StringVariable")], fn() {
                    case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.aget(l_parameters, jr.JInt(0))])) { True -> jr.JBool(True) False -> jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))]) }) {
                        True -> {
                        let l_source = case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.aget(l_parameters, jr.JInt(0))])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(0))]) False -> jr.call(this, "behaviorField_1", [jr.aget(l_parameters, jr.JInt(0))]) }
                        jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call_static("String", "valueOf_1", [l_source]), "compareTo_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))])]), jr.aget(l_parameters, jr.JInt(1)), jr.JInt(0)])))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("CompareArgumentAsString")], fn() {
                    jr.set(l_argument, jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.JStr("")])]))
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get(l_argument), "compareTo_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))])]), jr.aget(l_parameters, jr.JInt(1)), jr.JInt(0)])))
                Nil
            }),
            #(False, [jr.JStr("TiledSpriteObject::Opacity")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.get_field(jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), "opacity"), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("SceneVariableAsBoolean")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.eq(jr.call(jr.JBool(True), "equals_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.aget(l_parameters, jr.JInt(0))])]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))]))))
                Nil
            }),
            #(False, [jr.JStr("DepartScene")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "sceneStarted")))
                Nil
            }),
            #(False, [jr.JStr("KeyFromTextPressed")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "held_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])))
                Nil
            }),
            #(False, [jr.JStr("KeyFromTextReleased")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "justReleased_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])))
                Nil
            }),
            #(False, [jr.JStr("CollisionNP")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(this, "collides_2", [jr.aget(l_parameters, jr.JInt(0)), jr.aget(l_parameters, jr.JInt(1))])))
                Nil
            }),
            #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlippedY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FlippedY")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.lt(jr.get_field(jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), "scaleY"), jr.JInt(0))))
                Nil
            }),
            #(False, [jr.JStr("FlippableCapability::FlippableBehavior::FlippedX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("FlippedX")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.lt(jr.get_field(jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), "scaleX"), jr.JInt(0))))
                Nil
            }),
            #(False, [jr.JStr("Distance")], fn() {
                    jr.set(l_dx, jr.as_d(jr.sub(jr.call(this, "number_1", [jr.concat(jr.aget(l_parameters, jr.JInt(0)), jr.JStr(".CenterX()"))]), jr.call(this, "number_1", [jr.concat(jr.aget(l_parameters, jr.JInt(1)), jr.JStr(".CenterX()"))]))))
                    jr.set(l_dy, jr.as_d(jr.sub(jr.call(this, "number_1", [jr.concat(jr.aget(l_parameters, jr.JInt(0)), jr.JStr(".CenterY()"))]), jr.call(this, "number_1", [jr.concat(jr.aget(l_parameters, jr.JInt(1)), jr.JStr(".CenterY()"))]))))
                    jr.ret(jr.ne(l_inverted, jr.le(jr.call_static("Math", "hypot_2", [jr.get(l_dx), jr.get(l_dy)]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]))))
                Nil
            }),
            #(False, [jr.JStr("ObjectVariableAsBoolean")], fn() {
                    jr.set(l_flag, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), jr.aget(l_parameters, jr.JInt(1))]))
                    jr.ret(jr.ne(l_inverted, jr.eq(jr.call(jr.JBool(True), "equals_1", [jr.get(l_flag)]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(2))]))))
                Nil
            }),
            #(False, [jr.JStr("PosX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PosY")], fn() {
                    jr.set(l_position, jr.as_d(jr.call(this, "number_1", [jr.concat(jr.concat(jr.concat(jr.aget(l_parameters, jr.JInt(0)), jr.JStr(".")), jr.call(l_type, "substring_1", [jr.JInt(3)])), jr.JStr("()"))])))
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.get(l_position), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxCenterX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxLeft")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxRight")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxCenterY")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxTop")], fn() {
                Nil
            }),
            #(False, [jr.JStr("BoundingBoxBottom")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call_static("GDInstructionOperands", "property_2", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), l_type]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("PickedInstancesCount")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.call(this, "layers_1", [jr.aget(l_parameters, jr.JInt(0))]), "size_0", []), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::PlatformerObjectBehavior::IsMovingEvenALittle")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_field(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), "instructions"), "platforms"), "moving_1", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])])))
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::CanJump")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "canJump_1", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])])))
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::IsJumping")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "jumping_1", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])])))
                Nil
            }),
            #(False, [jr.JStr("GetArgumentAsBoolean")], fn() {
                    jr.ret(jr.ne(l_inverted, jr.call(this, "truth_1", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.call_static("GDInstructionOperands", "unquote_1", [jr.aget(l_parameters, jr.JInt(0))])])])])))
                Nil
            }),
            #(True, [], fn() {
                    jr.brk("")
                Nil
            })])
            Nil
            }
                case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("LayerVisible")])) {
                True -> {
                let l_layer = jr.cell(jr.call(this, "target_1", [jr.JStr("Object")]))
                jr.ret(jr.ne(l_inverted, case jr.truth(jr.call(jr.get(l_layer), "isVisible_0", [])) { True -> jr.call(jr.get_field(jr.get_field(jr.get(l_layer), "gdObject"), "gdLayerName"), "equals_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])]) False -> jr.JBool(False) }))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Visible")])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "isVisible_0", [])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SourisX")])) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("SourisY")]) }) {
                True -> {
                let l_layer = jr.cell(jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(3))]))
                let l_coordinate = jr.as_d(jr.to_d(case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SourisX")])) { True -> jr.add(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseX_0", []), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "cameraLeft_1", [jr.get(l_layer)])) False -> jr.add(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "MouseY_0", []), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "cameraTop_1", [jr.get(l_layer)])) }))
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [l_coordinate, jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SourisBouton")])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "touchStarted")))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Egal")])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }
                False -> Nil
            }
                let l_property = jr.as_i(jr.call(l_type, "lastIndexOf_1", [jr.JStr("::Property")]))
                case jr.truth(jr.gt(l_property, jr.JInt(0))) {
                True -> {
                let l_name = jr.call(this, "propertyPath_2", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(1))])]), jr.call(l_type, "substring_1", [jr.add(l_property, jr.JInt(10))])])
                let l_value = jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), l_name])
                case jr.truth(jr.eq(jr.alen(l_parameters), jr.JInt(2))) {
                    True -> {
                    jr.ret(jr.ne(l_inverted, jr.call(jr.JBool(True), "equals_1", [l_value])))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.instance_of(l_value, "String")) {
                    True -> {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_value, "compareTo_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(3))])]), jr.aget(l_parameters, jr.JInt(2)), jr.JInt(0)])))
                    Nil
                }
                    False -> Nil
                }
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_value, "doubleValue_0", []), jr.aget(l_parameters, jr.JInt(2)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "startsWith_1", [jr.concat(jr.get_field(this, "extension"), jr.JStr("::"))])) {
                True -> {
                jr.ret(jr.ne(l_inverted, jr.call(jr.JBool(True), "equals_1", [jr.call(this, "dispatch_2", [l_type, l_parameters])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("VarScene"), "equals_1", [l_type])) {
                True -> {
                case jr.truth(jr.call(jr.aget(l_parameters, jr.JInt(0)), "endsWith_1", [jr.JStr("]")])) {
                    True -> {
                    jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                    Nil
                }
                    False -> Nil
                }
                let l_path = jr.cell(jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))]))
                let l_left = case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get(l_path)])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get(l_path)]) False -> jr.JInt(0) }
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(l_left, "doubleValue_0", []), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(jr.JStr("Angle"), "equals_1", [l_type])) {
                True -> {
                let l_layer = jr.cell(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.aget(l_parameters, jr.JInt(0))]))
                jr.ret(jr.ne(l_inverted, jr.call_static("GDInstructionOperands", "compare_3", [jr.call(jr.get_field(jr.get(l_layer), "gdObject"), "Angle_0", []), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                Nil
            }
                False -> Nil
            }
                let l_instruction = jr.new("GDInstruction", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get_field(jr.outer(this, 1), "game"), jr.new_array("L", 1, [jr.JInt(0)]), l_type, l_inverted, l_parameters])
                jr.call(jr.get_field(l_instruction, "arguments"), "putAll_1", [jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments")])
                jr.ret(jr.call(l_instruction, "execute_0", []))
        jr.JNull
    })
}

fn c2_m31__truth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    case jr.truth(case jr.truth(jr.call(jr.JStr("true"), "equalsIgnoreCase_1", [l_value])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("yes"), "equalsIgnoreCase_1", [l_value]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("1"), "equals_1", [l_value]) }
}

fn c2_m32__overlap(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b] = jargs
    case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.ne(l_a, l_b)) { True -> jr.lt(jr.call(jr.get_field(l_a, "gdObject"), "X_0", []), jr.call(jr.get_field(l_b, "gdObject"), "X2_0", [])) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.get_field(l_a, "gdObject"), "X2_0", []), jr.call(jr.get_field(l_b, "gdObject"), "X_0", [])) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(jr.get_field(l_a, "gdObject"), "Y_0", []), jr.call(jr.get_field(l_b, "gdObject"), "Y2_0", [])) False -> jr.JBool(False) }) { True -> jr.gt(jr.call(jr.get_field(l_a, "gdObject"), "Y2_0", []), jr.call(jr.get_field(l_b, "gdObject"), "Y_0", [])) False -> jr.JBool(False) }
}

fn c2_m33__collides(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_first, l_second] = jargs
    jr.method(fn() {
                case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [l_first]))) {
                True -> {
                jr.ret(jr.JBool(False))
                Nil
            }
                False -> Nil
            }
                let l_a = jr.call(this, "target_1", [l_first])
                jr.for_each_simple(jr.call(this, "layers_1", [l_second]), fn(l_b) { {
                case jr.truth(jr.call(this, "overlap_2", [l_a, l_b])) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                Nil
            } })
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_m34__separate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_a, l_b] = jargs
    jr.method(fn() {
                case jr.truth(jr.not(jr.call(this, "overlap_2", [l_a, l_b]))) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_left = jr.as_i(jr.sub(jr.call(jr.get_field(l_b, "gdObject"), "X_0", []), jr.call(jr.get_field(l_a, "gdObject"), "X2_0", [])))
                let l_right = jr.as_i(jr.sub(jr.call(jr.get_field(l_b, "gdObject"), "X2_0", []), jr.call(jr.get_field(l_a, "gdObject"), "X_0", [])))
                let l_top = jr.as_i(jr.sub(jr.call(jr.get_field(l_b, "gdObject"), "Y_0", []), jr.call(jr.get_field(l_a, "gdObject"), "Y2_0", [])))
                let l_bottom = jr.as_i(jr.sub(jr.call(jr.get_field(l_b, "gdObject"), "Y2_0", []), jr.call(jr.get_field(l_a, "gdObject"), "Y_0", [])))
                let l_dx = jr.as_i(case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_left]), jr.call_static("Math", "abs_1", [l_right]))) { True -> l_left False -> l_right })
                let l_dy = jr.as_i(case jr.truth(jr.lt(jr.call_static("Math", "abs_1", [l_top]), jr.call_static("Math", "abs_1", [l_bottom]))) { True -> l_top False -> l_bottom })
                let l_horizontal = jr.lt(jr.call_static("Math", "abs_1", [l_dx]), jr.call_static("Math", "abs_1", [l_dy]))
                jr.call(l_a, "setPosition_3", [jr.add(jr.call(jr.get_field(l_a, "gdObject"), "X_0", []), case jr.truth(l_horizontal) { True -> l_dx False -> jr.JInt(0) }), jr.add(jr.call(jr.get_field(l_a, "gdObject"), "Y_0", []), case jr.truth(l_horizontal) { True -> jr.JInt(0) False -> l_dy }), jr.call(l_a, "getZP_0", [])])
                jr.call(l_a, "updateGDObject_1", [jr.JInt(0)])
        jr.JNull
    })
}

fn c2_m35__target(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
            let l_value = jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [l_name])
            case jr.truth(jr.not(jr.instance_of(l_value, "GDGameLayer"))) {
                True -> {
                jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("Missing object "), l_name)]))
                Nil
            }
                False -> Nil
            }
    l_value
}

fn c2_m36__propertypath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_behavior, l_property] = jargs
    jr.concat(jr.concat(jr.concat(jr.JStr("__behavior."), l_behavior), jr.JStr(".")), l_property)
}

fn c2_m44__defaultvalue(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key, l_type, l_value] = jargs
            let l_path = jr.call(this, "propertyPath_2", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Behavior")])]), l_key])
            let l_owner = jr.call(this, "target_1", [jr.JStr("Object")])
            case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(l_owner, "gdObject"), l_path]))) {
                True -> {
                let l_initial = jr.cell(jr.JNull)
                case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Number")])) {
                    True -> {
                    jr.set(l_initial, case jr.truth(jr.call(l_value, "isEmpty_0", [])) { True -> jr.JDouble(0.0) False -> jr.call_static("Double", "parseDouble_1", [jr.call(l_value, "replace_2", [jr.JChar(44), jr.JChar(46)])]) })
                    Nil
                }
                    False -> case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Boolean")])) {
                    True -> {
                    jr.set(l_initial, jr.call_static("Boolean", "valueOf_1", [l_value]))
                    Nil
                }
                    False -> {
                    jr.set(l_initial, l_value)
                    Nil
                }
                }
                }
                jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(l_owner, "gdObject"), l_path, jr.get(l_initial)])
                Nil
            }
                False -> Nil
            }
    jr.JNull
}

fn c2_m45__fieldpath(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    jr.call(this, "propertyPath_2", [jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Behavior")])]), l_key])
}

fn c2_m46__hasbehaviorfield(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    case jr.truth(case jr.truth(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.JStr("Behavior")])) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.JStr("Object")]), "GDGameLayer") False -> jr.JBool(False) }) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(jr.call(this, "target_1", [jr.JStr("Object")]), "gdObject"), jr.call(this, "fieldPath_1", [l_key])]) False -> jr.JBool(False) }
}

fn c2_m47__behaviorfield(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_key] = jargs
    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.call(this, "target_1", [jr.JStr("Object")]), "gdObject"), jr.call(this, "fieldPath_1", [l_key])])
}

fn c2_m48__text(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_value] = jargs
    jr.method(fn() {
                let l_expression = jr.call(l_value, "trim_0", [])
                case jr.truth(case jr.truth(jr.not(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [l_expression]))) { True -> jr.call(this, "hasBehaviorField_1", [l_expression]) False -> jr.JBool(False) }) {
                True -> {
                let l_field = jr.call(this, "behaviorField_1", [l_expression])
                case jr.truth(jr.instance_of(l_field, "String")) {
                    True -> {
                    jr.ret(l_field)
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
                let l_dot = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)]))
                let l_separator = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JStr("::")]))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(l_dot, jr.JInt(0))) { True -> jr.gt(l_separator, l_dot) False -> jr.JBool(False) }) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr("()")]) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_expression, "indexOf_1", [jr.JChar(40)]), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(2))) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_dot])]), "GDGameLayer") False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(32)]), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(43)]), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.call_static("String", "valueOf_1", [jr.call(this, "property_1", [jr.call(l_expression, "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")])])]))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.call_super("GDInstructionOperands", this, "text_1", [l_value]))
        jr.JNull
    })
}

fn c2_m49__property(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
    jr.method(fn() {
                let l_dot = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)]))
                let l_marker = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JStr("::")]))
                let l_name = jr.call(l_expression, "substring_2", [jr.add(l_dot, jr.JInt(1)), l_marker])
                let l_behavior = jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [l_name, l_name])])
                let l_owner = jr.call(this, "target_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_dot])])
                let l_member = jr.call(l_expression, "substring_2", [jr.add(l_marker, jr.JInt(2)), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(2))])
                case jr.truth(case jr.truth(jr.call(jr.JStr("PlayingCard"), "equals_1", [l_behavior])) { True -> jr.JBool(True) False -> case jr.truth(jr.call(jr.JStr("Behavior"), "equals_1", [l_name])) { True -> jr.call(jr.JStr("PlayingCard"), "equals_1", [jr.get_field(this, "behaviorType")]) False -> jr.JBool(False) } }) {
                True -> {
                case jr.truth(case jr.truth(case jr.truth(jr.call(jr.JStr("Value"), "equals_1", [l_member])) { True -> jr.JBool(True) False -> jr.call(jr.JStr("SuiteId"), "equals_1", [l_member]) }) { True -> jr.JBool(True) False -> jr.call(jr.JStr("Id"), "equals_1", [l_member]) }) {
                    True -> {
                    jr.ret(jr.call_static("GDInstructionOperands", "cardNumber_2", [jr.call_inherited(this, "GDExtensionExpression$Frame", "cardId_2", [l_owner, l_behavior]), l_member]))
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_member, "equals_1", [jr.JStr("MaxSpeed")])) {
                True -> {
                jr.ret(jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "maximumSpeed_1", [l_owner]))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_member, "startsWith_1", [jr.JStr("Property")])) {
                True -> {
                jr.ret(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(l_owner, "gdObject"), jr.call(this, "propertyPath_2", [l_behavior, jr.call(l_member, "substring_1", [jr.JInt(8)])])]))
                Nil
            }
                False -> Nil
            }
                let l_type = case jr.truth(case jr.truth(jr.call(jr.JStr("Behavior"), "equals_1", [l_name])) { True -> jr.not(jr.call(jr.get_field(this, "behaviorType"), "isEmpty_0", [])) False -> jr.JBool(False) }) { True -> jr.get_field(this, "behaviorType") False -> l_behavior }
                let l_node = jr.call(jr.get_field(jr.outer(this, 1), "game"), "extensionNode_2", [jr.concat(jr.concat(jr.concat(jr.concat(jr.concat(jr.get_field(this, "extension"), jr.JStr("__")), l_type), jr.JStr("__")), l_member), jr.JStr("GDNode")), jr.get_field(this, "registry")])
                jr.call(l_node, "processExtensionParams_4", [jr.array_of("L", [this, l_owner, l_behavior]), jr.new_array("I", 1, [jr.JInt(3)]), jr.new_array("J", 1, [jr.JInt(3)]), jr.new_array("F", 1, [jr.JInt(3)])])
                jr.ret(jr.call(l_node, "getReturnValue_0", []))
        jr.JNull
    })
}

fn c2_m50__number(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_source] = jargs
    jr.method(fn() {
                let l_expression = jr.call(jr.call(jr.call(l_source, "trim_0", []), "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")]), "replace_2", [jr.JStr("this.gdUtil."), jr.JStr("")])
                case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("PlayingCard::")])) {
                True -> {
                jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "number_1", [l_expression])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(this, "hasBehaviorField_1", [l_expression])) { True -> jr.instance_of(jr.call(this, "behaviorField_1", [l_expression]), "Number") False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_d(jr.call(jr.call(this, "behaviorField_1", [l_expression]), "doubleValue_0", [])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("Inventories[")])) {
                True -> {
                jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "number_1", [jr.call_inherited(this, "GDExtensionExpression$Frame", "structurePath_1", [l_expression])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("round(")])) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_d(jr.call_static("Math", "round_1", [jr.call(this, "number_1", [jr.call(l_expression, "substring_2", [jr.JInt(6), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])])])))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("RandomFloatInRange(")])) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
                True -> {
                let l_args = jr.call(l_expression, "substring_2", [jr.JInt(19), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])
                let l_split = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_args, jr.JStr(",")]))
                jr.ret(jr.as_d(jr.to_d(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "RandomFloatInRange_2", [jr.call(this, "number_1", [jr.call(l_args, "substring_2", [jr.JInt(0), l_split])]), jr.call(this, "number_1", [jr.call(l_args, "substring_1", [jr.add(l_split, jr.JInt(1))])])]))))
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(jr.call(l_expression, "startsWith_1", [jr.JStr("max(")])) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr(")")]) False -> jr.JBool(False) }) {
                True -> {
                let l_args = jr.call(l_expression, "substring_2", [jr.JInt(4), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(1))])
                let l_split = jr.as_i(jr.call_static("GDInstructionOperands", "operator_2", [l_args, jr.JStr(",")]))
                jr.ret(jr.as_d(jr.call_static("Math", "max_2", [jr.call(this, "number_1", [jr.call(l_args, "substring_2", [jr.JInt(0), l_split])]), jr.call(this, "number_1", [jr.call(l_args, "substring_1", [jr.add(l_split, jr.JInt(1))])])])))
                Nil
            }
                False -> Nil
            }
                let l_dot = jr.as_i(jr.call(l_expression, "indexOf_1", [jr.JChar(46)]))
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.gt(l_dot, jr.JInt(0))) { True -> jr.gt(jr.call(l_expression, "indexOf_1", [jr.JStr("::")]), l_dot) False -> jr.JBool(False) }) { True -> jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "get_1", [jr.call(l_expression, "substring_2", [jr.JInt(0), l_dot])]), "GDGameLayer") False -> jr.JBool(False) }) { True -> jr.call(l_expression, "endsWith_1", [jr.JStr("()")]) False -> jr.JBool(False) }) { True -> jr.eq(jr.call(l_expression, "indexOf_1", [jr.JChar(40)]), jr.sub(jr.call(l_expression, "length_0", []), jr.JInt(2))) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(42)]), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(47)]), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(43)]), jr.JInt(0)) False -> jr.JBool(False) }) { True -> jr.lt(jr.call(l_expression, "indexOf_1", [jr.JChar(45)]), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.ret(jr.as_d(jr.call(jr.call(this, "property_1", [l_expression]), "doubleValue_0", [])))
                Nil
            }
                False -> Nil
            }
                jr.ret(jr.as_d(jr.call_super("GDInstructionOperands", this, "number_1", [l_expression])))
        jr.JNull
    })
}

fn c2_m51__paintcolor(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_drawing, l_color, l_alpha] = jargs
    let l_alpha = jr.as_i(l_alpha)
            let l_first = jr.as_i(jr.call(l_color, "indexOf_1", [jr.JChar(59)]))
            let l_last = jr.as_i(jr.call(l_color, "lastIndexOf_1", [jr.JChar(59)]))
            let l_rgb = jr.as_i(jr.add(jr.add(jr.mul(jr.call_static("Integer", "parseInt_1", [jr.call(l_color, "substring_2", [jr.JInt(0), l_first])]), jr.JInt(65536)), jr.mul(jr.call_static("Integer", "parseInt_1", [jr.call(l_color, "substring_2", [jr.add(l_first, jr.JInt(1)), l_last])]), jr.JInt(256))), jr.call_static("Integer", "parseInt_1", [jr.call(l_color, "substring_1", [jr.add(l_last, jr.JInt(1))])])))
            jr.call(l_drawing, "addFillColor_1", [jr.call(jr.call_static("BasicColorFactory", "getInstance_0", []), "createInstanceA_2", [jr.shl(l_alpha, jr.JInt(24)), l_rgb])])
    jr.JNull
}

fn c2_m52__draw(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_kind, l_args] = jargs
    jr.method(fn() {
                let l_drawing = jr.get_field(jr.call(this, "target_1", [jr.aget(l_args, jr.JInt(0))]), "primitiveDrawing")
                {
                    let l_x = jr.cell(jr.JInt(0))
                    let l_y = jr.cell(jr.JInt(0))
                    let l_right = jr.cell(jr.JInt(0))
                    let l_bottom = jr.cell(jr.JInt(0))
                    let l_border = jr.cell(jr.JInt(0))
                    let l_cx = jr.cell(jr.JInt(0))
                    let l_cy = jr.cell(jr.JInt(0))
                    let l_radius = jr.cell(jr.JInt(0))
            jr.switch(l_kind, [
            #(False, [jr.JStr("FillOpacity")], fn() {
                    jr.set_field(this, "opacity", jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(2))]))))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("OutlineOpacity")], fn() {
                    jr.set_field(this, "outlineOpacity", jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(2))]))))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("OutlineSize")], fn() {
                    jr.set_field(this, "outlineWidth", jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(2))]))))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("FillColor")], fn() {
                    jr.set_field(this, "fillColor", jr.call(this, "color_1", [jr.aget(l_args, jr.JInt(1))]))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("OutlineColor")], fn() {
                    jr.set_field(this, "outlineColor", jr.call(this, "color_1", [jr.aget(l_args, jr.JInt(1))]))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("Rectangle")], fn() {
                    jr.set(l_x, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(1))]))))
                    jr.set(l_y, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(2))]))))
                    jr.set(l_right, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(3))]))))
                    jr.set(l_bottom, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(4))]))))
                    jr.set(l_border, jr.as_i(jr.get_field(this, "outlineWidth")))
                    case jr.truth(jr.gt(jr.get(l_border), jr.JInt(0))) {
                        True -> {
                        jr.call(this, "paintColor_3", [l_drawing, jr.get_field(this, "outlineColor"), jr.get_field(this, "outlineOpacity")])
                        jr.call(l_drawing, "addFillRectangle_4", [jr.get(l_x), jr.get(l_y), jr.get(l_right), jr.get(l_bottom)])
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "paintColor_3", [l_drawing, jr.get_field(this, "fillColor"), jr.get_field(this, "opacity")])
                    jr.call(l_drawing, "addFillRectangle_4", [jr.add(jr.get(l_x), jr.get(l_border)), jr.add(jr.get(l_y), jr.get(l_border)), jr.sub(jr.get(l_right), jr.get(l_border)), jr.sub(jr.get(l_bottom), jr.get(l_border))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("Circle")], fn() {
                    jr.set(l_cx, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(1))]))))
                    jr.set(l_cy, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(2))]))))
                    jr.set(l_radius, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_args, jr.JInt(3))]))))
                    jr.call(this, "paintColor_3", [l_drawing, jr.get_field(this, "fillColor"), jr.get_field(this, "opacity")])
                    {
                        let l_row = jr.cell(jr.as_i(jr.neg(jr.get(l_radius))))
                        jr.for_simple(fn() { jr.le(jr.get(l_row), jr.get(l_radius)) }, fn() { jr.incr(fn() { jr.get(l_row) }, fn(jv) { jr.set(l_row, jv) }, 1, True) Nil }, fn() {
                        let l_chord = jr.as_i(jr.to_i(jr.call_static("Math", "sqrt_1", [jr.sub(jr.mul(jr.to_d(jr.get(l_radius)), jr.to_d(jr.get(l_radius))), jr.mul(jr.to_d(jr.get(l_row)), jr.to_d(jr.get(l_row))))])))
                        jr.call(l_drawing, "addFillRectangle_4", [jr.sub(jr.get(l_cx), l_chord), jr.add(jr.get(l_cy), jr.get(l_row)), jr.add(jr.add(jr.get(l_cx), l_chord), jr.JInt(1)), jr.add(jr.add(jr.get(l_cy), jr.get(l_row)), jr.JInt(1))])
                        Nil
                    })
                        Nil
                    }
                    jr.ret(jr.JNull)
                Nil
            }),
            #(True, [], fn() {
                    jr.throw(jr.new("UnsupportedOperationException", [jr.concat(jr.JStr("Primitive drawing "), l_kind)]))
                Nil
            })])
            Nil
            }
        jr.JNull
    })
}

fn c2_m53__color(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_arg] = jargs
    case jr.truth(jr.call(l_arg, "contains_1", [jr.JStr("::")])) { True -> jr.call_static("String", "valueOf_1", [jr.call(this, "property_1", [jr.call(l_arg, "replace_2", [jr.JStr("::this.gdUtil."), jr.JStr("::")])])]) False -> jr.call(this, "text_1", [l_arg]) }
}

fn c2_m54__action(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_type, l_inverted, l_parameters] = jargs
    jr.method(fn() {
                case jr.truth(jr.get_field(this, "receiverDeleted")) {
                True -> {
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                {
                    let l_outline = jr.cell(jr.JNull)
                    let l_shadow = jr.cell(jr.JNull)
                    let l_label = jr.cell(jr.JNull)
                    let l_content = jr.cell(jr.JNull)
                    let l_event_action = jr.cell(jr.JNull)
                    let l_action_args = jr.cell(jr.JNull)
                    let l_action = jr.cell(jr.JNull)
                    let l_turning = jr.cell(jr.JNull)
                    let l_difference = jr.cell(jr.JDouble(0.0))
                    let l_speed_limit = jr.cell(jr.JDouble(0.0))
                    let l_max_turn = jr.cell(jr.JDouble(0.0))
                    let l_rotated = jr.cell(jr.JNull)
                    let l_aimed = jr.cell(jr.JNull)
                    let l_dx = jr.cell(jr.JDouble(0.0))
                    let l_dy = jr.cell(jr.JDouble(0.0))
                    let l_direction = jr.cell(jr.JDouble(0.0))
                    let l_operation = jr.cell(jr.JNull)
                    let l_copy_out = jr.cell(jr.JBool(False))
                    let l_operands = jr.cell(jr.JNull)
                    let l_instruction = jr.cell(jr.JNull)
                    let l_effect = jr.cell(jr.JNull)
                    let l_name = jr.cell(jr.JNull)
                    let l_created = jr.cell(jr.JNull)
                    let l_target = jr.cell(jr.JNull)
                    let l_size = jr.cell(jr.JInt(0))
                    let l_owner_layer = jr.cell(jr.JNull)
                    let l_field_name = jr.cell(jr.JNull)
                    let l_prefix = jr.cell(jr.JNull)
            jr.switch(l_type, [
            #(False, [jr.JStr("PlayingCard::PlayingCard::SetCardId")], fn() {
                    jr.call_inherited(this, "GDExtensionExpression$Frame", "setCardId_3", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(1))])]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("Tween::TweenBehavior::AddObjectWidthTween2")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Tween::TweenBehavior::AddObjectHeightTween2")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "tweens"), "startSize_8", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))]), jr.call(l_type, "endsWith_1", [jr.JStr("WidthTween2")]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(4))]), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "sceneTime_0", []), jr.to_j(jr.mul(jr.JDouble(1000.0), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(5))]))), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(6))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::ChangeColor")], fn() {
                    jr.set_field(jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "textStyle_0", []), "color", jr.call_static("GDRichText", "rgb_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])]))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::ShowShadow")], fn() {
                    jr.set_field(jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "textStyle_0", []), "shadow", case jr.truth(jr.call(jr.JStr("yes"), "equals_1", [jr.aget(l_parameters, jr.JInt(1))])) { True -> jr.JBool(True) False -> jr.call_static("Boolean", "parseBoolean_1", [jr.aget(l_parameters, jr.JInt(1))]) })
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::SetOutline")], fn() {
                    jr.set(l_outline, jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "textStyle_0", []))
                    jr.set_field(jr.get(l_outline), "outline", jr.as_i(jr.call_static("GDRichText", "rgb_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])))
                    jr.set_field(jr.get(l_outline), "outlineWidth", jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]))))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::SetShadow")], fn() {
                    jr.set(l_shadow, jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "textStyle_0", []))
                    jr.set_field(jr.get(l_shadow), "shadowColor", jr.as_i(jr.call_static("GDRichText", "rgb_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])))
                    jr.set_field(jr.get(l_shadow), "distance", jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))]))))
                    jr.set_field(jr.get(l_shadow), "direction", jr.as_d(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(4))])))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::Text::SetFontSize")], fn() {
                    jr.set_field(jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "textStyle_0", []), "size", jr.as_i(jr.call_static("Math", "max_2", [jr.JInt(1), jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]))])))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TextObject::String")], fn() {
                    jr.set(l_label, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_content, jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))]))
                    jr.call(jr.get(l_label), "setText_1", [case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.aget(l_parameters, jr.JInt(1))])) { True -> jr.concat(jr.call(jr.get(l_label), "Text_0", []), jr.get(l_content)) False -> jr.get(l_content) }])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TiledSpriteObject::Opacity")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SetX")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SetY")], fn() {
                    jr.set(l_event_action, case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SetX")])) { True -> jr.JStr("MettreX") False -> case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SetY")])) { True -> jr.JStr("MettreY") False -> case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("TiledSpriteObject::Opacity")])) { True -> jr.JStr("Opacity") False -> l_type } } })
                    jr.set(l_action_args, jr.call_static("Arrays", "copyOf_2", [l_parameters, jr.alen(l_parameters)]))
                    case jr.truth(case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("SetX")])) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("SetY")]) }) {
                        True -> {
                        jr.aset(jr.get(l_action_args), jr.JInt(2), jr.call_static("Double", "toString_1", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_action, jr.new("GDInstruction", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get_field(jr.outer(this, 1), "game"), jr.new_array("L", 1, [jr.JInt(0)]), jr.get(l_event_action), jr.JBool(False), jr.get(l_action_args)]))
                    jr.call(jr.get_field(jr.get(l_action), "arguments"), "putAll_1", [jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments")])
                    jr.call(jr.get(l_action), "execute_0", [])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("RotateTowardAngle")], fn() {
                    jr.set(l_turning, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_difference, jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(1))]), jr.to_d(jr.call(jr.get_field(jr.get(l_turning), "gdObject"), "Angle_0", []))), jr.JDouble(360.0)])))
                    jr.set(l_speed_limit, jr.as_d(jr.call_static("Math", "abs_1", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])))
                    jr.set(l_max_turn, jr.as_d(case jr.truth(jr.eq(jr.get(l_speed_limit), jr.JDouble(0.0))) { True -> jr.JInt(180) False -> jr.mul(jr.get(l_speed_limit), jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "TimeDelta_0", [])) }))
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "eventForces"), "rotate_2", [jr.get(l_turning), jr.call_static("Math", "max_2", [jr.neg(jr.get(l_max_turn)), jr.call_static("Math", "min_2", [jr.get(l_max_turn), jr.get(l_difference)])])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetAngle")], fn() {
                    jr.set(l_rotated, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.call(jr.get_field(jr.get(l_rotated), "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])), jr.get(l_rotated)])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("AddForceTowardPosition")], fn() {
                Nil
            }),
            #(False, [jr.JStr("RotateTowardPosition")], fn() {
                    jr.set(l_aimed, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_dx, jr.as_d(jr.sub(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(1))]), jr.to_d(jr.call(jr.get_field(jr.get(l_aimed), "gdObject"), "CenterX_0", [])))))
                    jr.set(l_dy, jr.as_d(jr.sub(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]), jr.to_d(jr.call(jr.get_field(jr.get(l_aimed), "gdObject"), "CenterY_0", [])))))
                    case jr.truth(case jr.truth(jr.eq(jr.get(l_dx), jr.JDouble(0.0))) { True -> jr.eq(jr.get(l_dy), jr.JDouble(0.0)) False -> jr.JBool(False) }) {
                        True -> {
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_direction, jr.as_d(jr.call_static("Math", "toDegrees_1", [jr.call_static("Math", "atan2_2", [jr.get(l_dy), jr.get(l_dx)])])))
                    case jr.truth(jr.call(jr.JStr("AddForceTowardPosition"), "equals_1", [l_type])) {
                        True -> {
                        jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "eventForces"), "add_3", [jr.get(l_aimed), jr.get(l_direction), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])
                        Nil
                    }
                        False -> {
                        let l_current = jr.as_d(jr.to_d(jr.call(jr.get_field(jr.get(l_aimed), "gdObject"), "Angle_0", [])))
                        let l_speed = jr.as_d(jr.call_static("Math", "abs_1", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])]))
                        let l_limit = jr.as_d(case jr.truth(jr.eq(l_speed, jr.JDouble(0.0))) { True -> jr.JInt(180) False -> jr.mul(l_speed, jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "util"), "TimeDelta_0", [])) })
                        let l_turn = jr.as_d(jr.call_static("Math", "IEEEremainder_2", [jr.sub(jr.get(l_direction), l_current), jr.JInt(360)]))
                        jr.call(jr.get_field(jr.get(l_aimed), "gdObject"), "setAngle_2", [jr.to_s(jr.call_static("Math", "round_1", [jr.add(l_current, jr.call_static("Math", "max_2", [jr.neg(l_limit), jr.call_static("Math", "min_2", [l_limit, l_turn])]))])), jr.get(l_aimed)])
                        Nil
                    }
                    }
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("AddForceAL")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "eventForces"), "add_3", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(1))]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ClearForces")], fn() {
                Nil
            }),
            #(False, [jr.JStr("Arreter")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "eventForces"), "stop_1", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetNumberVariable")], fn() {
                    case jr.truth(jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        jr.call(this, "assign_4", [jr.get_field(jr.call(this, "target_1", [jr.JStr("Object")]), "gdObject"), jr.call(this, "fieldPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(2))])
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(this, "assign_3", [jr.aget(l_parameters, jr.JInt(0)), jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(2))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetBooleanVariable")], fn() {
                    case jr.truth(jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.call(this, "target_1", [jr.JStr("Object")]), "gdObject"), jr.call(this, "fieldPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))])])
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SetStringVariable")], fn() {
                    case jr.truth(case jr.truth(jr.not(jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))]))) { True -> jr.call(jr.JStr("="), "equals_1", [jr.aget(l_parameters, jr.JInt(1))]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))])])
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    case jr.truth(jr.call(this, "hasBehaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])) {
                        True -> {
                        let l_prefix = jr.cell(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.aget(l_parameters, jr.JInt(1))])) { True -> jr.call_static("String", "valueOf_1", [jr.call(this, "behaviorField_1", [jr.aget(l_parameters, jr.JInt(0))])]) False -> jr.JStr("") })
                        jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.call(this, "target_1", [jr.JStr("Object")]), "gdObject"), jr.call(this, "fieldPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.concat(jr.get(l_prefix), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))]))])
                        jr.ret(jr.JNull)
                        Nil
                    }
                        False -> Nil
                    }
                    jr.brk("")
                Nil
            }),
            #(False, [jr.JStr("SceneVariablePushNumber")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SceneVariableRemoveAt")], fn() {
                Nil
            }),
            #(False, [jr.JStr("GlobalVariableRemoveAt")], fn() {
                Nil
            }),
            #(False, [jr.JStr("GlobalVariablePushString")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PushStringToObjectVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CopyVariableToArgument")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CopyVariableToArgument2")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CopyArgumentToVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("CopyArgumentToVariable2")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlaySound")], fn() {
                    jr.call(jr.get_field(jr.outer(this, 1), "game"), "playExtensionSound_1", [jr.aget(l_parameters, jr.JInt(1))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetZOrder")], fn() {
                Nil
            }),
            #(False, [jr.JStr("VariableRemoveChild")], fn() {
                    jr.set(l_operation, case jr.truth(jr.call(jr.JStr("CopyArgumentToVariable"), "equals_1", [l_type])) { True -> jr.JStr("CopyArgumentToVariable2") False -> l_type })
                    jr.set(l_copy_out, case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("CopyVariableToArgument")])) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("CopyVariableToArgument2")]) })
                    jr.set(l_operands, case jr.truth(jr.get(l_copy_out)) { True -> jr.array_of("L", [jr.aget(l_parameters, jr.JInt(0)), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(1))])]) False -> l_parameters })
                    jr.set(l_instruction, jr.new("GDInstruction", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get_field(jr.outer(this, 1), "game"), jr.new_array("L", 1, [jr.JInt(0)]), jr.get(l_operation), jr.JBool(False), jr.get(l_operands)]))
                    jr.call(jr.get_field(jr.get(l_instruction), "arguments"), "putAll_1", [jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments")])
                    jr.call(jr.get(l_instruction), "execute_0", [])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ResetTimer")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "resetTimer_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("RemoveTimer")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "removeTimer_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ModVarGlobal")], fn() {
                    jr.call(this, "assign_4", [jr.get_field(jr.outer(this, 1), "game"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(2))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ModVarGlobalTxt")], fn() {
                    {
                        let l_path = jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))])
                        let l_before = case jr.truth(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.aget(l_parameters, jr.JInt(1))])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(jr.outer(this, 1), "game"), l_path]) False -> jr.JBool(False) }) { True -> jr.call(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.outer(this, 1), "game"), l_path]), "toString_0", []) False -> jr.JStr("") }
                        jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.outer(this, 1), "game"), l_path, jr.concat(l_before, jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))]))])
                        jr.ret(jr.JNull)
                        Nil
                    }
                Nil
            }),
            #(False, [jr.JStr("SetGlobalVariableAsBoolean")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.outer(this, 1), "game"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ResetObjectTimer")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "resetObjectTimer_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("RemoveObjectTimer")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "removeObjectTimer_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetReturnBoolean")], fn() {
                    jr.set_field(this, "returned", jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set_field(this, "hasReturn", jr.JBool(True))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetReturnString")], fn() {
                    jr.set_field(this, "returned", jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set_field(this, "hasReturn", jr.JBool(True))
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("EnableEffect")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SetEffectStringParameter")], fn() {
                    jr.set(l_effect, jr.new("GDInstruction", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.get_field(jr.outer(this, 1), "game"), jr.new_array("L", 1, [jr.JInt(0)]), l_type, jr.JBool(False), l_parameters]))
                    jr.call(jr.get_field(jr.get(l_effect), "arguments"), "putAll_1", [jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments")])
                    jr.call(jr.get(l_effect), "execute_0", [])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetSceneVariableAsBoolean")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_inherited(this, "GDExtensionExpression$Frame", "scene"), jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(1))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("Create")], fn() {
                    jr.set(l_name, jr.aget(l_parameters, jr.JInt(1)))
                    case jr.truth(jr.not(jr.call(jr.get_field(this, "factories"), "containsKey_1", [jr.get(l_name)]))) {
                        True -> {
                        jr.throw(jr.new("IllegalArgumentException", [jr.concat(jr.JStr("No creation binding for "), jr.get(l_name))]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.set(l_created, jr.call(jr.call(jr.get_field(this, "factories"), "get_1", [jr.get(l_name)]), "create_4", [jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))])), jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(4))])]))
                    jr.call(jr.call(this, "layers_1", [jr.get(l_name)]), "add_1", [jr.get(l_created)])
                    jr.call(this, "select_2", [jr.get(l_name), jr.get(l_created)])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("ChangeWidth")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ChangeHeight")], fn() {
                    jr.set(l_target, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_size, jr.as_i(jr.to_i(jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(2))]))))
                    case jr.truth(jr.not(jr.call(jr.JStr("="), "equals_1", [jr.aget(l_parameters, jr.JInt(1))]))) {
                        True -> {
                        jr.throw(jr.new("UnsupportedOperationException", [jr.concat(jr.concat(l_type, jr.JStr(" ")), jr.aget(l_parameters, jr.JInt(1)))]))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_field(jr.get(l_target), "gdObject"), "updateSize_2", [case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("ChangeWidth")])) { True -> jr.get(l_size) False -> jr.get_field(jr.get_field(jr.get(l_target), "gdObject"), "width") }, case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("ChangeHeight")])) { True -> jr.get(l_size) False -> jr.get_field(jr.get_field(jr.get(l_target), "gdObject"), "height") }])
                    jr.call(jr.get(l_target), "updateSize_0", [])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("Delete")], fn() {
                    jr.for_each_simple(jr.call(this, "layers_1", [jr.aget(l_parameters, jr.JInt(0))]), fn(l_any_type) { {
                        case jr.truth(jr.not(jr.call(l_any_type, "isDestroyed_0", []))) {
                            True -> {
                            jr.call(l_any_type, "setDestroyed_1", [jr.JBool(True)])
                            Nil
                        }
                            False -> Nil
                        }
                        Nil
                    } })
                    jr.call(jr.call(this, "layers_1", [jr.aget(l_parameters, jr.JInt(0))]), "clear_0", [])
                    case jr.truth(case jr.truth(jr.call(jr.JStr("Object"), "equals_1", [jr.aget(l_parameters, jr.JInt(0))])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "containsKey_1", [jr.JStr("Behavior")]) False -> jr.JBool(False) }) {
                        True -> {
                        jr.set_field(this, "receiverDeleted", jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "remove_1", [jr.aget(l_parameters, jr.JInt(0))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("TopDownMovementBehavior::SimulateLeftKey")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TopDownMovementBehavior::SimulateRightKey")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TopDownMovementBehavior::SimulateUpKey")], fn() {
                Nil
            }),
            #(False, [jr.JStr("TopDownMovementBehavior::SimulateDownKey")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "topDown"), "control_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(l_type, "substring_2", [jr.add(jr.call(l_type, "indexOf_1", [jr.JStr("::Simulate")]), jr.JInt(10)), jr.sub(jr.call(l_type, "length_0", []), jr.JInt(3))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::SimulateRightKey")], fn() {
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::SimulateLeftKey")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "control_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), case jr.truth(jr.call(l_type, "endsWith_1", [jr.JStr("RightKey")])) { True -> jr.JStr("Right") False -> jr.JStr("Left") }])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::MaxSpeed")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "setMaximumSpeed_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::IgnoreDefaultControls")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "ignoreControls_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(2))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("PlatformBehavior::ChangePlatformType")], fn() {
                    jr.call(jr.get_field(jr.get_inherited(this, "GDExtensionExpression$Frame", "state"), "platforms"), "jumpThrough_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.call(jr.JStr("Jumpthru"), "equals_1", [jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(2))])])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetBooleanObjectVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("SetObjectVariableAsBoolean")], fn() {
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), jr.aget(l_parameters, jr.JInt(1)), jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(2))])])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SeparateFromObjects")], fn() {
                    jr.for_each_simple(jr.call(this, "layers_1", [jr.aget(l_parameters, jr.JInt(1))]), fn(l_other) { {
                        jr.call(this, "separate_2", [jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), l_other])
                        Nil
                    } })
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetStringObjectVariable")], fn() {
                    jr.set(l_owner_layer, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]))
                    jr.set(l_field_name, jr.call(this, "indexedPath_1", [jr.aget(l_parameters, jr.JInt(1))]))
                    jr.set(l_prefix, case jr.truth(case jr.truth(jr.call(jr.JStr("+"), "equals_1", [jr.aget(l_parameters, jr.JInt(2))])) { True -> jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "has_2", [jr.get_field(jr.get(l_owner_layer), "gdObject"), jr.get(l_field_name)]) False -> jr.JBool(False) }) { True -> jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [jr.get_field(jr.get(l_owner_layer), "gdObject"), jr.get(l_field_name)])]) False -> jr.JStr("") })
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.get(l_owner_layer), "gdObject"), jr.get(l_field_name), jr.concat(jr.get(l_prefix), jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(3))]))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(False, [jr.JStr("SetNumberObjectVariable")], fn() {
                Nil
            }),
            #(False, [jr.JStr("ModVarObjet")], fn() {
                    jr.call(this, "assign_4", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(2)), jr.aget(l_parameters, jr.JInt(3))])
                    jr.ret(jr.JNull)
                Nil
            }),
            #(True, [], fn() {
                    jr.brk("")
                Nil
            })])
            Nil
            }
                case jr.truth(jr.call(l_type, "startsWith_1", [jr.JStr("PrimitiveDrawing::")])) {
                True -> {
                jr.call(this, "draw_2", [jr.call(l_type, "substring_1", [jr.call(jr.JStr("PrimitiveDrawing::"), "length_0", [])]), l_parameters])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Montre")])) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("Cache")]) }) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("Show")]) }) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("Hide")]) }) {
                True -> {
                jr.call(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "setVisible_1", [case jr.truth(jr.call(l_type, "equals_1", [jr.JStr("Montre")])) { True -> jr.JBool(True) False -> jr.call(l_type, "equals_1", [jr.JStr("Show")]) }])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                let l_separator = jr.as_i(jr.call(l_type, "lastIndexOf_1", [jr.JStr("::")]))
                case jr.truth(jr.gt(l_separator, jr.JInt(0))) {
                True -> {
                let l_member = jr.call(l_type, "substring_1", [jr.add(l_separator, jr.JInt(2))])
                case jr.truth(case jr.truth(jr.call(l_member, "startsWith_1", [jr.JStr("SetProperty")])) { True -> jr.eq(jr.alen(l_parameters), jr.JInt(3)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_behavior = jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(1))])])
                    let l_path = jr.call(this, "propertyPath_2", [l_behavior, jr.call(l_member, "substring_1", [jr.call(jr.JStr("SetProperty"), "length_0", [])])])
                    jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject"), l_path, jr.call(this, "truth_1", [jr.aget(l_parameters, jr.JInt(2))])])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.call(l_member, "startsWith_1", [jr.JStr("SetProperty")])) { True -> jr.eq(jr.alen(l_parameters), jr.JInt(4)) False -> jr.JBool(False) }) {
                    True -> {
                    let l_behavior = jr.call_static("String", "valueOf_1", [jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "arguments"), "getOrDefault_2", [jr.aget(l_parameters, jr.JInt(1)), jr.aget(l_parameters, jr.JInt(1))])])
                    let l_path = jr.call(this, "propertyPath_2", [l_behavior, jr.call(l_member, "substring_1", [jr.call(jr.JStr("SetProperty"), "length_0", [])])])
                    let l_owner = jr.get_field(jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), "gdObject")
                    case jr.truth(jr.instance_of(jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "get_2", [l_owner, l_path]), "String")) {
                        True -> {
                        jr.call(jr.get_inherited(this, "GDExtensionExpression$Frame", "variables"), "set_3", [l_owner, l_path, jr.call(this, "text_1", [jr.aget(l_parameters, jr.JInt(3))])])
                        Nil
                    }
                        False -> {
                        jr.call(this, "assign_4", [l_owner, l_path, jr.aget(l_parameters, jr.JInt(2)), jr.aget(l_parameters, jr.JInt(3))])
                        Nil
                    }
                    }
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(case jr.truth(jr.ge(jr.alen(l_parameters), jr.JInt(4))) { True -> jr.call(jr.aget(l_parameters, jr.JInt(2)), "equals_1", [jr.JStr("=")]) False -> jr.JBool(False) }) {
                    True -> {
                    let l_node = jr.call(jr.get_field(jr.outer(this, 1), "game"), "extensionNode_2", [jr.concat(jr.call(l_type, "replace_2", [jr.JStr("::"), jr.JStr("__")]), jr.JStr("GDNode")), jr.get_field(this, "registry")])
                    let l_objects = jr.array_of("L", [this, jr.call(this, "target_1", [jr.aget(l_parameters, jr.JInt(0))]), jr.aget(l_parameters, jr.JInt(1)), jr.call_static("Double", "valueOf_1", [jr.call(this, "number_1", [jr.aget(l_parameters, jr.JInt(3))])])])
                    jr.call(l_node, "processExtensionParams_4", [l_objects, jr.new_array("I", 1, [jr.JInt(4)]), jr.new_array("J", 1, [jr.JInt(4)]), jr.new_array("F", 1, [jr.JInt(4)])])
                    jr.ret(jr.JNull)
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> Nil
            }
                case jr.truth(jr.call(l_type, "startsWith_1", [jr.concat(jr.get_field(this, "extension"), jr.JStr("::"))])) {
                True -> {
                jr.call(this, "dispatch_2", [l_type, l_parameters])
                jr.ret(jr.JNull)
                Nil
            }
                False -> Nil
            }
                jr.throw(jr.new("UnsupportedOperationException", [jr.concat(jr.JStr("Extension action "), l_type)]))
        jr.JNull
    })
}

fn c2_m55__setresult(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_expression] = jargs
            jr.set_field(this, "result", jr.call(this, "number_1", [l_expression]))
    jr.JNull
}

fn c2_jinit12(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scene, l_game, l_registry] = jargs
            jr.super_init("GDInstructionOperands", this, [l_scene, l_game])
            c2_jfields(this)
            jr.set_field(this, "registry", l_registry)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDExtensionExpression$Frame",
        "org.allbinary.game.canvas.GDExtensionExpression$Frame",
        "GDInstructionOperands",
        [],
        False,
        [#("groups", jr.JNull), #("factories", jr.JNull), #("iterationCount", jr.JInt(0)), #("result", jr.JDouble(0.0)), #("returned", jr.JNull), #("hasReturn", jr.JBool(False)), #("receiverDeleted", jr.JBool(False)), #("registry", jr.JNull), #("extension", jr.JNull), #("behaviorType", jr.JNull), #("opacity", jr.JInt(0)), #("outlineOpacity", jr.JInt(0)), #("outlineWidth", jr.JInt(0)), #("fillColor", jr.JNull), #("outlineColor", jr.JNull)],
        [],
        [
            jr.Method("canContinue_0", [], False, c2_m4__cancontinue), 
            jr.Method("repetitions_1", ["String"], False, c2_m5__repetitions), 
            jr.Method("indexedPath_1", ["String"], False, c2_m6__indexedpath), 
            jr.Method("bind_2", ["String", "Object"], False, c2_m13__bind), 
            jr.Method("layers_1", ["String"], False, c2_m14__layers), 
            jr.Method("snapshot_1", ["String"], False, c2_m15__snapshot), 
            jr.Method("select_2", ["String", "GDGameLayer"], False, c2_m16__select), 
            jr.Method("collect_2", ["String", "ArrayList"], False, c2_m17__collect), 
            jr.Method("countInstances_2", ["String", "boolean"], False, c2_m18__countinstances), 
            jr.Method("childKeys_1", ["String"], False, c2_m19__childkeys), 
            jr.Method("bindChild_4", ["String", "String", "String", "String"], False, c2_m20__bindchild), 
            jr.Method("animateClones_0", [], False, c2_m21__animateclones), 
            jr.Method("snapPointyGrid_0", [], False, c2_m22__snappointygrid), 
            jr.Method("setNoiseFrequency_0", [], False, c2_m23__setnoisefrequency), 
            jr.Method("readNoiseFrequency_0", [], False, c2_m24__readnoisefrequency), 
            jr.Method("assign_3", ["String", "String", "String"], False, c2_m25__assign), 
            jr.Method("assign_4", ["Object", "String", "String", "String"], False, c2_m26__assign), 
            jr.Method("firstStep_1", ["String"], False, c2_m27__firststep), 
            jr.Method("timerSeconds_1", ["StringArr"], False, c2_m28__timerseconds), 
            jr.Method("dispatch_2", ["String", "StringArr"], False, c2_m29__dispatch), 
            jr.Method("condition_3", ["String", "boolean", "StringArr"], False, c2_m30__condition), 
            jr.Method("truth_1", ["String"], False, c2_m31__truth), 
            jr.Method("overlap_2", ["GDGameLayer", "GDGameLayer"], False, c2_m32__overlap), 
            jr.Method("collides_2", ["String", "String"], False, c2_m33__collides), 
            jr.Method("separate_2", ["GDGameLayer", "GDGameLayer"], False, c2_m34__separate), 
            jr.Method("target_1", ["String"], False, c2_m35__target), 
            jr.Method("propertyPath_2", ["String", "String"], False, c2_m36__propertypath), 
            jr.Method("defaultValue_3", ["String", "String", "String"], False, c2_m44__defaultvalue), 
            jr.Method("fieldPath_1", ["String"], False, c2_m45__fieldpath), 
            jr.Method("hasBehaviorField_1", ["String"], False, c2_m46__hasbehaviorfield), 
            jr.Method("behaviorField_1", ["String"], False, c2_m47__behaviorfield), 
            jr.Method("text_1", ["String"], False, c2_m48__text), 
            jr.Method("property_1", ["String"], False, c2_m49__property), 
            jr.Method("number_1", ["String"], False, c2_m50__number), 
            jr.Method("paintColor_3", ["GDPrimitiveDrawing", "String", "int"], False, c2_m51__paintcolor), 
            jr.Method("draw_2", ["String", "StringArr"], False, c2_m52__draw), 
            jr.Method("color_1", ["String"], False, c2_m53__color), 
            jr.Method("action_3", ["String", "boolean", "StringArr"], False, c2_m54__action), 
            jr.Method("setResult_1", ["String"], False, c2_m55__setresult), 
            jr.Method("jinit_3", ["GDSceneGlobals", "GDGlobals", "Object"], False, c2_jinit12)],
        c2_jfields,
        c2_jclinit,
    )
}

