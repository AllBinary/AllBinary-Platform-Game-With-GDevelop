// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDAnimationBehaviorBase

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "logUtil", jr.call_static("LogUtil", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GDAnimationBehaviorBase", "instance", jr.new("GDAnimationBehaviorBase", []))
    jr.JNull
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GDAnimationBehaviorBase", "instance")
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_animation_interface_factory_interface_array] = jargs
        let l_size = jr.as_i(jr.alen(l_animation_interface_factory_interface_array))
        let l_init_indexed_animation_interface_array = jr.new_array("L", 1, [l_size])
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.try_catch(fn() {
                jr.aset(l_init_indexed_animation_interface_array, jr.get(l_index), jr.call(jr.aget(l_animation_interface_factory_interface_array, jr.get(l_index)), "getInstance_1", [jr.call(l_gd_object, "hashCode_0", [])]))
                Nil
            }, [#(["Exception"], fn(l_e) { {
                let l_common_strings = jr.call_static("CommonStrings", "getInstance_0", [])
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "append_1", [jr.call(jr.aget(l_animation_interface_factory_interface_array, jr.get(l_index)), "toString_0", [])]), "append_1", [jr.JStr(" index: ")]), "appendint_1", [jr.get(l_index)]), "toString_0", []), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
                jr.call(jr.get_field(this, "logUtil"), "put_4", [jr.call(l_gd_object, "toString_0", []), this, jr.get_field(l_common_strings, "CONSTRUCTOR"), l_e])
                Nil
            } })], fn() { Nil })
            Nil
        })
            Nil
        }
    l_init_indexed_animation_interface_array
}

fn c1_m5__setanimationarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_rotation_animation_interface_array] = jargs
    jr.JNull
}

fn c1_m6__hasfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JBool(False)
}

fn c1_m7__setfocus(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_focused] = jargs
    jr.JNull
}

fn c1_m8__add(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer] = jargs
    jr.JNull
}

fn c1_m9__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_gd_object] = jargs
    jr.JNull
}

fn c1_m10__setrotation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_angle_adjustment] = jargs
    let l_angle_adjustment = jr.as_s(l_angle_adjustment)
    jr.JNull
}

fn c1_m11__animate(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_init_indexed_animation_interface_array, l_time_delta] = jargs
    let l_time_delta = jr.as_j(l_time_delta)
    jr.JNull
}

fn c1_m12__tostring(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_string_buffer] = jargs
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("Object", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDAnimationBehaviorBase",
        "org.allbinary.game.layer.GDAnimationBehaviorBase",
        "Object",
        [],
        False,
        [#("logUtil", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("init_2", ["GDObject", "AnimationInterfaceFactoryInterfaceArr"], False, c1_m4__init), 
            jr.Method("setAnimationArray_1", ["IndexedAnimationArr"], False, c1_m5__setanimationarray), 
            jr.Method("hasFocus_0", [], False, c1_m6__hasfocus), 
            jr.Method("setFocus_1", ["boolean"], False, c1_m7__setfocus), 
            jr.Method("add_1", ["GDGameLayer"], False, c1_m8__add), 
            jr.Method("set_2", ["GDGameLayer", "GDObject"], False, c1_m9__set), 
            jr.Method("setRotation_2", ["GDGameLayer", "short"], False, c1_m10__setrotation), 
            jr.Method("animate_3", ["GDObject", "IndexedAnimationArr", "long"], False, c1_m11__animate), 
            jr.Method("toString_2", ["GDObject", "StringMaker"], False, c1_m12__tostring), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

