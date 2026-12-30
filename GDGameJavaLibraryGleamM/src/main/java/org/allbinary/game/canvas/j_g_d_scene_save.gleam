// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class()]
}

// class GDSceneSave

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "settings", jr.new("HashMap", []))
    jr.set_field(this, "saveFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "loadFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "lastSave", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.set_field(this, "lastLoad", jr.as_j(jr.to_j(jr.JInt(-1))))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m11__clear(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.set_field(this, "saveFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "loadFrame", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "lastSave", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.set_field(this, "lastLoad", jr.as_j(jr.to_j(jr.JInt(-1))))
        jr.call(jr.get_field(this, "settings"), "clear_0", [])
    jr.JNull
}

fn c1_m12__configure(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_standard, l_profiles] = jargs
        jr.call(jr.get_field(this, "settings"), "put_2", [l_name, jr.new("GDSceneSave$Profiles", [l_standard, l_profiles])])
    jr.JNull
}

fn c1_m13__completed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_save, l_success, l_frame] = jargs
    let l_frame = jr.as_j(l_frame)
    case jr.truth(l_save) { True -> case jr.truth(jr.eq(jr.get_field(this, "saveFrame"), l_frame)) { True -> jr.eq(jr.get_field(this, "saved"), l_success) False -> jr.JBool(False) } False -> case jr.truth(jr.eq(jr.get_field(this, "loadFrame"), l_frame)) { True -> jr.eq(jr.get_field(this, "loaded"), l_success) False -> jr.JBool(False) } }
}

fn c1_m14__elapsed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_save, l_now] = jargs
    let l_now = jr.as_j(l_now)
        let l_then = jr.as_j(case jr.truth(l_save) { True -> jr.get_field(this, "lastSave") False -> jr.get_field(this, "lastLoad") })
    jr.as_d(case jr.truth(jr.lt(l_then, jr.JLong(0))) { True -> jr.JInt(-1) False -> jr.mul(jr.to_d(jr.sub(l_now, l_then)), jr.JDouble(0.001)) })
}

fn c1_m15__allowed(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_variable, l_profile] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(jr.get_field(this, "settings"), "containsKey_1", [l_variable])) {
            True -> {
            jr.ret(jr.call(jr.call(jr.get_field(this, "settings"), "get_1", [l_variable]), "allows_1", [l_profile]))
            Nil
        }
            False -> Nil
        }
            jr.ret(case jr.truth(jr.call(l_profile, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_static("GDSceneSave", "DEFAULT"), "equals_1", [l_profile]) })
        jr.JNull
    })
}

fn c1_m16__variables(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_vars, l_scope, l_names, l_profile, l_data, l_save] = jargs
        jr.for_each("", l_names, fn(l_name) { {
            case jr.truth(jr.not(jr.call(this, "allowed_2", [l_name, l_profile]))) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            case jr.truth(l_save) {
                True -> {
                let l_value = jr.call(l_vars, "get_2", [l_scope, l_name])
                case jr.truth(case jr.truth(case jr.truth(jr.instance_of(l_value, "Number")) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "String") }) { True -> jr.JBool(True) False -> jr.instance_of(l_value, "Boolean") }) {
                    True -> {
                    jr.call(l_data, "put_2", [l_name, l_value])
                    Nil
                }
                    False -> Nil
                }
                Nil
            }
                False -> case jr.truth(jr.call(l_data, "has_1", [l_name])) {
                True -> {
                jr.call(l_vars, "set_3", [l_scope, l_name, jr.call(l_data, "get_1", [l_name])])
                Nil
            }
                False -> Nil
            }
            }
            Nil
        } })
    jr.JNull
}

fn c1_m17__capture(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_factory] = jargs
        let l_records = jr.new("JSONArray", [])
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_loop("", fn() { jr.lt(jr.get(l_i), jr.call(jr.get_field(l_factory, "instances"), "size_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_layer = jr.call(jr.get_field(l_factory, "instances"), "get_1", [jr.get(l_i)])
            case jr.truth(jr.call(l_layer, "isDestroyed_0", [])) {
                True -> {
                jr.cont("")
                Nil
            }
                False -> Nil
            }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            let l_row = jr.new("JSONObject", [])
            jr.call(l_row, "put_2", [jr.JStr("x"), jr.call(l_any_type, "X_0", [])])
            jr.call(l_row, "put_2", [jr.JStr("y"), jr.call(l_any_type, "Y_0", [])])
            jr.call(l_row, "put_2", [jr.JStr("angle"), jr.to_i(jr.call(l_any_type, "Angle_0", []))])
            jr.call(l_row, "put_2", [jr.JStr("animation"), jr.get_field(l_any_type, "animation")])
            jr.call(l_row, "put_2", [jr.JStr("z"), jr.get_field(l_any_type, "zOrder")])
            jr.call(l_row, "put_2", [jr.JStr("layer"), jr.get_field(l_any_type, "gdLayerName")])
            jr.call(l_row, "put_2", [jr.JStr("visible"), jr.call(l_layer, "isVisible_0", [])])
            jr.call(l_records, "put_1", [l_row])
            Nil
        })
            Nil
        }
    l_records
}

fn c1_m18__restore(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_factory, l_records] = jargs
        {
            let l_i = jr.cell(jr.as_i(jr.sub(jr.call(jr.get_field(l_factory, "instances"), "size_0", []), jr.JInt(1))))
            jr.for_simple(fn() { jr.ge(jr.get(l_i), jr.call(l_records, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, -1, True) Nil }, fn() {
            jr.call(jr.call(jr.get_field(l_factory, "instances"), "get_1", [jr.get(l_i)]), "setDestroyed_1", [jr.JBool(True)])
            Nil
        })
            Nil
        }
        {
            let l_i = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_i), jr.call(l_records, "length_0", [])) }, fn() { jr.incr(fn() { jr.get(l_i) }, fn(jv) { jr.set(l_i, jv) }, 1, True) Nil }, fn() {
            let l_row = jr.call(l_records, "getJSONObject_1", [jr.get(l_i)])
            let l_x = jr.as_i(jr.call(l_row, "getInt_1", [jr.JStr("x")]))
            let l_y = jr.as_i(jr.call(l_row, "getInt_1", [jr.JStr("y")]))
            let l_layer_name = jr.call(l_row, "getString_1", [jr.JStr("layer")])
            let l_layer = case jr.truth(jr.lt(jr.get(l_i), jr.call(jr.get_field(l_factory, "instances"), "size_0", []))) { True -> jr.call(jr.get_field(l_factory, "instances"), "get_1", [jr.get(l_i)]) False -> jr.call(l_factory, "create_4", [l_state, l_x, l_y, l_layer_name]) }
            let l_any_type = jr.get_field(l_layer, "gdObject")
            jr.set_field(l_any_type, "gdLayerName", l_layer_name)
            jr.set_field(l_any_type, "zOrder", jr.as_i(jr.call(l_row, "getInt_1", [jr.JStr("z")])))
            jr.call(l_layer, "setPosition_3", [l_x, l_y, jr.get_field(l_any_type, "zOrder")])
            jr.call(l_layer, "updateGDObject_1", [jr.JInt(0)])
            case jr.truth(jr.call(l_any_type, "setAnimationByIndex_1", [jr.call(l_row, "getInt_1", [jr.JStr("animation")])])) {
                True -> {
                jr.call(l_layer, "resetAnimation_0", [])
                Nil
            }
                False -> Nil
            }
            jr.call(l_any_type, "setAngle_2", [jr.to_s(jr.call(l_row, "getInt_1", [jr.JStr("angle")])), l_layer])
            case jr.truth(jr.call(l_state, "hasPhysics_0", [])) {
                True -> {
                jr.call(jr.call(l_state, "physics_0", []), "restorePlacement_1", [l_layer])
                Nil
            }
                False -> Nil
            }
            jr.call(l_layer, "setVisible_1", [jr.call(l_row, "getBoolean_1", [jr.JStr("visible")])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m19__run(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_state, l_scene, l_globals, l_definition, l_slot, l_profile, l_save, l_client] = jargs
        let l_name = jr.concat(jr.JStr("GDState_"), jr.call(jr.call(l_slot, "replace_2", [jr.JChar(47), jr.JChar(95)]), "replace_2", [jr.JChar(92), jr.JChar(95)]))
        jr.try_catch(fn() {
            let l_data = jr.cell(jr.JNull)
            case jr.truth(l_save) {
                True -> {
                jr.set(l_data, jr.new("JSONObject", []))
                jr.call(jr.get(l_data), "put_2", [jr.JStr("globals"), jr.new("JSONObject", [])])
                jr.call(jr.get(l_data), "put_2", [jr.JStr("scene"), jr.new("JSONObject", [])])
                jr.call(jr.get(l_data), "put_2", [jr.JStr("sprites"), jr.new("JSONObject", [])])
                Nil
            }
                False -> {
                jr.set(l_data, jr.call(jr.call(jr.call(l_state, "load_3", [l_name, l_client, jr.JBool(False)]), "getJSONObject_1", [jr.JStr("snapshot")]), "getJSONObject_1", [jr.JStr("value")]))
                Nil
            }
            }
            jr.call(this, "variables_6", [jr.get_field(l_state, "variables"), l_globals, jr.get_field(l_definition, "globals"), l_profile, jr.call(jr.get(l_data), "getJSONObject_1", [jr.JStr("globals")]), l_save])
            jr.call(this, "variables_6", [jr.get_field(l_state, "variables"), l_scene, jr.get_field(l_definition, "locals"), l_profile, jr.call(jr.get(l_data), "getJSONObject_1", [jr.JStr("scene")]), l_save])
            let l_sprites = jr.call(jr.get(l_data), "getJSONObject_1", [jr.JStr("sprites")])
            jr.for_each("", jr.call(jr.get_field(l_definition, "types"), "keySet_0", []), fn(l_type) { {
                case jr.truth(jr.not(jr.call(jr.call(jr.get_field(l_definition, "profiles"), "get_1", [l_type]), "allows_1", [l_profile]))) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                let l_factory = jr.call(jr.get_field(l_definition, "types"), "get_1", [l_type])
                case jr.truth(l_save) {
                    True -> {
                    jr.call(l_sprites, "put_2", [l_type, jr.call_static("GDSceneSave", "capture_1", [l_factory])])
                    Nil
                }
                    False -> case jr.truth(jr.call(l_sprites, "has_1", [l_type])) {
                    True -> {
                    jr.call_static("GDSceneSave", "restore_3", [l_state, l_factory, jr.call(l_sprites, "getJSONArray_1", [l_type])])
                    Nil
                }
                    False -> Nil
                }
                }
                Nil
            } })
            case jr.truth(l_save) {
                True -> {
                jr.call(l_state, "storeValue_5", [l_name, jr.new("JSONObject", []), jr.JStr("snapshot"), jr.get(l_data), l_client])
                jr.set_field(this, "lastSave", jr.as_j(jr.call(l_state, "sceneTime_0", [])))
                jr.set_field(this, "saved", jr.JBool(True))
                Nil
            }
                False -> {
                jr.set_field(this, "lastLoad", jr.as_j(jr.call(l_state, "sceneTime_0", [])))
                jr.set_field(this, "loaded", jr.JBool(True))
                Nil
            }
            }
            Nil
        }, [#(["Exception"], fn(l_failure) { {
            case jr.truth(l_save) {
                True -> {
                jr.set_field(this, "saved", jr.JBool(False))
                Nil
            }
                False -> {
                jr.set_field(this, "loaded", jr.JBool(False))
                Nil
            }
            }
            Nil
        } })], fn() { Nil })
        case jr.truth(l_save) {
            True -> {
            jr.set_field(this, "saveFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            Nil
        }
            False -> {
            jr.set_field(this, "loadFrame", jr.as_j(jr.call(l_state, "frameIndex_0", [])))
            Nil
        }
        }
    case jr.truth(l_save) { True -> jr.get_field(this, "saved") False -> jr.get_field(this, "loaded") }
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSceneSave",
        "org.allbinary.game.canvas.GDSceneSave",
        "Object",
        [],
        False,
        [#("settings", jr.JNull), #("saveFrame", jr.JLong(0)), #("loadFrame", jr.JLong(0)), #("lastSave", jr.JLong(0)), #("lastLoad", jr.JLong(0)), #("saved", jr.JBool(False)), #("loaded", jr.JBool(False))],
        [#("DEFAULT", jr.JStr("default"))],
        [
            jr.Method("clear_0", [], False, c1_m11__clear), 
            jr.Method("configure_3", ["String", "boolean", "String"], False, c1_m12__configure), 
            jr.Method("completed_3", ["boolean", "boolean", "long"], False, c1_m13__completed), 
            jr.Method("elapsed_2", ["boolean", "long"], False, c1_m14__elapsed), 
            jr.Method("allowed_2", ["String", "String"], False, c1_m15__allowed), 
            jr.Method("variables_6", ["GDInstructionVariables", "Object", "ArrayList", "String", "JSONObject", "boolean"], False, c1_m16__variables), 
            jr.Method("capture_1", ["GDExtensionObjectList"], True, c1_m17__capture), 
            jr.Method("restore_3", ["GDInstructionState", "GDExtensionObjectList", "JSONArray"], True, c1_m18__restore), 
            jr.Method("run_8", ["GDInstructionState", "GDSceneGlobals", "GDGlobals", "GDSceneSave$Definition", "String", "String", "boolean", "AbeClientInformationInterface"], False, c1_m19__run), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GDSceneSave$Profiles

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m4__allows(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_profile] = jargs
    jr.method(fn() {
                jr.for_each("", jr.call(l_profile, "split_1", [jr.JStr(",")]), fn(l_candidate) { {
                let l_value = jr.call(l_candidate, "trim_0", [])
                case jr.truth(case jr.truth(case jr.truth(jr.call(l_value, "isEmpty_0", [])) { True -> jr.JBool(True) False -> jr.call(jr.get_static("GDSceneSave", "DEFAULT"), "equals_1", [l_value]) }) { True -> jr.get_field(this, "standard") False -> jr.JBool(False) }) {
                    True -> {
                    jr.ret(jr.JBool(True))
                    Nil
                }
                    False -> Nil
                }
                case jr.truth(jr.call(l_value, "isEmpty_0", [])) {
                    True -> {
                    jr.cont("")
                    Nil
                }
                    False -> Nil
                }
                jr.for_each_simple(jr.get_field(this, "names"), fn(l_name) { {
                    case jr.truth(jr.call(l_value, "equals_1", [jr.call(l_name, "trim_0", [])])) {
                        True -> {
                        jr.ret(jr.JBool(True))
                        Nil
                    }
                        False -> Nil
                    }
                    Nil
                } })
                Nil
            } })
                jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c2_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_standard, l_names] = jargs
    jr.super_init("Object", this, [])
    c2_jfields(this)
            jr.set_field(this, "standard", l_standard)
            jr.set_field(this, "names", jr.call(l_names, "split_1", [jr.JStr(",")]))
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GDSceneSave$Profiles",
        "org.allbinary.game.canvas.GDSceneSave$Profiles",
        "Object",
        [],
        False,
        [#("standard", jr.JBool(False)), #("names", jr.JNull)],
        [],
        [
            jr.Method("allows_1", ["String"], False, c2_m4__allows), 
            jr.Method("jinit_2", ["boolean", "String"], False, c2_jinit3)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GDSceneSave$Definition

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "profiles", jr.new("HashMap", []))
    jr.set_field(this, "types", jr.new("HashMap", []))
    jr.set_field(this, "globals", jr.new("ArrayList", []))
    jr.set_field(this, "locals", jr.new("ArrayList", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m5__variable(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_global] = jargs
            case jr.truth(l_global) {
                True -> {
                jr.call(jr.get_field(this, "globals"), "add_1", [l_name])
                Nil
            }
                False -> {
                jr.call(jr.get_field(this, "locals"), "add_1", [l_name])
                Nil
            }
            }
    jr.JNull
}

fn c3_m6__anytype(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_factory, l_standard, l_profiles] = jargs
            jr.call(jr.get_field(this, "profiles"), "put_2", [l_name, jr.new("GDSceneSave$Profiles", [l_standard, l_profiles])])
            jr.call(jr.get_field(this, "types"), "put_2", [l_name, l_factory])
    jr.JNull
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GDSceneSave$Definition",
        "org.allbinary.game.canvas.GDSceneSave$Definition",
        "Object",
        [],
        False,
        [#("profiles", jr.JNull), #("types", jr.JNull), #("globals", jr.JNull), #("locals", jr.JNull)],
        [],
        [
            jr.Method("variable_2", ["String", "boolean"], False, c3_m5__variable), 
            jr.Method("anyType_4", ["String", "GDExtensionObjectList", "boolean", "String"], False, c3_m6__anytype), 
            jr.Method("jinit_0", [], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

