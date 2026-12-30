// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDRotationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "frameUtil", jr.call_static("FrameUtil", "getInstance_0", []))
    jr.set_field(this, "rotationAnimationInterfaceArrayP", jr.get_field(jr.call_static("NullRotationAnimationFactory", "getFactoryInstance_0", []), "NULL_ROTATION_ANIMATION_ARRAY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_animation_interface_factory_interface_array] = jargs
        let l_size = jr.as_i(jr.alen(l_animation_interface_factory_interface_array))
        let l_init_indexed_animation_interface_array = jr.new_array("L", 1, [l_size])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.try_catch(fn() {
                jr.aset(l_init_indexed_animation_interface_array, jr.get(l_index), jr.call(jr.aget(l_animation_interface_factory_interface_array, jr.get(l_index)), "getInstance_1", [jr.JInt(0)]))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(jr.get_inherited(this, "GDRotationBehavior", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(jr.aget(l_animation_interface_factory_interface_array, jr.get(l_index)), "toString_0", [])]), "append_1", [jr.JStr(" index: ")]), "appendint_1", [jr.get(l_index)]), "toString_0", []), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
                jr.call(jr.get_inherited(this, "GDRotationBehavior", "logUtil"), "put_4", [jr.call(l_gd_object, "toString_0", []), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
        jr.set_field(this, "rotationAnimationInterfaceArrayP", l_init_indexed_animation_interface_array)
    l_init_indexed_animation_interface_array
}

fn c1_m4__setanimationarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rotation_animation_interface_array] = jargs
        jr.set_field(this, "rotationAnimationInterfaceArrayP", l_rotation_animation_interface_array)
    jr.JNull
}

fn c1_m5__getrotationanimationinterfacearray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_field(this, "rotationAnimationInterfaceArrayP")
}

fn c1_m6__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_gd_object] = jargs
        let l_size = jr.as_i(jr.alen(jr.get_field(this, "rotationAnimationInterfaceArrayP")))
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.call(jr.aget(jr.get_field(this, "rotationAnimationInterfaceArrayP"), jr.get(l_index)), "setFrame_1", [jr.call(jr.get_field(this, "frameUtil"), "getFrameForAngle_2", [jr.to_s(jr.JInt(0)), jr.JInt(1)])])
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_m7__setrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_angle_adjustment] = jargs
    let l_angle_adjustment = jr.as_s(l_angle_adjustment)
        let l_gd_object = jr.get_field(l_game_layer, "gdObject")
        let l_rotation_animation = jr.cell(jr.JNull)
        jr.set(l_rotation_animation, jr.aget(jr.get_field(this, "rotationAnimationInterfaceArrayP"), jr.get_field(l_gd_object, "animation")))
        case jr.truth(jr.gt(jr.to_i(l_angle_adjustment), jr.JInt(0))) {
            True -> {
            let l_value = jr.cell(jr.as_s(l_angle_adjustment))
            jr.while_simple(fn() { jr.gt(jr.to_i(jr.get(l_value)), jr.JInt(0)) }, fn() {
                jr.call(jr.get(l_rotation_animation), "nextRotation_0", [])
                jr.incr(fn() { jr.get(l_value) }, fn(jv) { jr.set(l_value, jv) }, -1, True)
                Nil
            })
            Nil
        }
            False -> {
            let l_value = jr.cell(jr.as_s(l_angle_adjustment))
            jr.while_simple(fn() { jr.lt(jr.to_i(jr.get(l_value)), jr.JInt(0)) }, fn() {
                jr.call(jr.get(l_rotation_animation), "previousRotation_0", [])
                jr.incr(fn() { jr.get(l_value) }, fn(jv) { jr.set(l_value, jv) }, 1, True)
                Nil
            })
            Nil
        }
        }
    jr.JNull
}

fn c1_m8__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_string_buffer] = jargs
        let l_rotation_animation = jr.aget(jr.get_field(this, "rotationAnimationInterfaceArrayP"), jr.get_field(l_gd_object, "animation"))
        jr.call(jr.call(l_string_buffer, "append_1", [jr.get_field(jr.call_static("GraphicsStrings", "getInstance_0", []), "ANGLE")]), "appendint_1", [jr.to_i(jr.call(jr.call(l_rotation_animation, "getAngleInfoP_0", []), "getAngle_0", []))])
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDRotationBehavior",
        "org.allbinary.game.layer.GDRotationBehavior",
        "GDAnimationBehaviorBase",
        [],
        False,
        [#("frameUtil", jr.JNull), #("rotationAnimationInterfaceArrayP", jr.JNull)],
        [],
        [
            jr.Method("init_2", ["GDObject", "AnimationInterfaceFactoryInterfaceArr"], False, c1_m3__init), 
            jr.Method("setAnimationArray_1", ["IndexedAnimationArr"], False, c1_m4__setanimationarray), 
            jr.Method("getRotationAnimationInterfaceArray_0", [], False, c1_m5__getrotationanimationinterfacearray), 
            jr.Method("set_2", ["GDGameLayer", "GDObject"], False, c1_m6__set), 
            jr.Method("setRotation_2", ["GDGameLayer", "short"], False, c1_m7__setrotation), 
            jr.Method("toString_2", ["GDObject", "StringMaker"], False, c1_m8__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

