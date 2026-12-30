// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDCustomCollidableBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__iscollision(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
        let l_collision_mask_custom_game_layer = l_collision_layer
    jr.call_super("CollidableBaseBehavior", this, "isCollision_2", [l_owner_layer, l_collision_layer])
}

fn c1_m5__iscollision2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_field(jr.call(l_collision_layer, "getCollidableInferface_0", []), "conditionWIthGroupActions"), "groupWithActionsList"), "size_0", []), jr.JInt(0))) {
            True -> {
            case jr.truth(jr.ne(jr.aget(jr.call(l_owner_layer, "getGroupInterface_0", []), jr.JInt(0)), jr.aget(jr.call(l_collision_layer, "getGroupInterface_0", []), jr.JInt(0)))) {
                True -> {
                jr.ret(jr.call_super("CollidableBaseBehavior", this, "isCollision_2", [l_owner_layer, l_collision_layer]))
                Nil
            }
                False -> Nil
            }
            Nil
        }
            False -> {
            Nil
        }
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m6__collide(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collision_layer] = jargs
    jr.method(fn() {
            case jr.truth(jr.call(l_collision_layer, "isDestroyed_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.call(l_owner_layer, "isDestroyed_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            case jr.truth(jr.gt(jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "groupWithActionsList"), "size_0", []), jr.JInt(0))) {
            True -> {
            let l_group_interface_array = jr.call(l_collision_layer, "getGroupInterface_0", [])
            let l_size = jr.as_i(jr.alen(l_group_interface_array))
            let l_index_of_group = jr.cell(jr.as_i(jr.JInt(0)))
            let l_node = jr.cell(jr.JNull)
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.set(l_index_of_group, jr.as_i(jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "groupWithActionsList"), "indexOf_1", [jr.aget(l_group_interface_array, jr.get(l_index))])))
                case jr.truth(jr.ge(jr.get(l_index_of_group), jr.JInt(0))) {
                    True -> {
                    jr.set(l_node, jr.call(jr.get_field(jr.get_field(this, "conditionWIthGroupActions"), "actionForGroupsList"), "get_1", [jr.get(l_index_of_group)]))
                    case jr.truth(jr.JBool(True)) {
                        True -> {
                        jr.throw(jr.new("RuntimeException", []))
                        Nil
                    }
                        False -> Nil
                    }
                    let l_temp_game_layer_util = jr.call_static("TempGameLayerUtil", "getInstance_0", [])
                    jr.call(l_temp_game_layer_util, "clear_0", [])
                    jr.aset(jr.get_field(l_temp_game_layer_util, "gameLayerArray"), jr.JInt(0), l_owner_layer)
                    jr.aset(jr.get_field(l_temp_game_layer_util, "gameLayerArray"), jr.JInt(1), l_collision_layer)
                    jr.call(l_temp_game_layer_util, "clear2_0", [])
                    Nil
                }
                    False -> Nil
                }
                Nil
            })
                Nil
            }
            Nil
        }
            False -> {
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m7__iscollisioninterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("No Longer Used"), this])
    jr.JBool(False)
}

fn c1_m8__collideinterface(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collidable_interface_composite_interface] = jargs
        jr.call_static("ForcedLogUtil", "log_2", [jr.JStr("No Longer Used"), this])
    jr.JNull
}

fn c1_m9__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_owner_layer, l_collision_layer, l_string_builder] = jargs
        let l_size = jr.cell(jr.as_i(jr.alen(jr.call(l_owner_layer, "getGroupInterface_0", []))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.aget(jr.call(l_owner_layer, "getGroupInterface_0", []), jr.get(l_index))])])
            Nil
        })
            Nil
        }
        jr.call(l_string_builder, "append_1", [jr.JStr(" != ")])
        jr.set(l_size, jr.as_i(jr.alen(jr.call(l_collision_layer, "getGroupInterface_0", []))))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.get(l_size)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(l_string_builder, "append_1", [jr.call(jr.get_field(this, "stringUtil"), "toString_1", [jr.aget(jr.call(l_collision_layer, "getGroupInterface_0", []), jr.get(l_index))])])
            Nil
        })
            Nil
        }
    jr.call(l_string_builder, "toString_0", [])
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_collidable_behavior, l_collidable] = jargs
        jr.super_init("CollidableBaseBehavior", this, [l_collidable])
        c1_jfields(this)
        jr.set_field(this, "conditionWIthGroupActions", l_collidable_behavior)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDCustomCollidableBehavior",
        "org.allbinary.game.layer.special.GDCustomCollidableBehavior",
        "CollidableBaseBehavior",
        [],
        False,
        [#("stringUtil", jr.JNull), #("conditionWIthGroupActions", jr.JNull)],
        [],
        [
            jr.Method("isCollision_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m4__iscollision), 
            jr.Method("isCollision2_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m5__iscollision2), 
            jr.Method("collide_2", ["CollidableCompositeLayer", "CollidableCompositeLayer"], False, c1_m6__collide), 
            jr.Method("isCollisionInterface_2", ["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], False, c1_m7__iscollisioninterface), 
            jr.Method("collideInterface_2", ["CollidableCompositeLayer", "CollidableInterfaceCompositeInterface"], False, c1_m8__collideinterface), 
            jr.Method("toString_3", ["CollidableCompositeLayer", "CollidableCompositeLayer", "StringMaker"], False, c1_m9__tostring), 
            jr.Method("jinit_2", ["GDConditionWithGroupActions", "boolean"], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}


