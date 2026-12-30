// Generated Code Do Not Modify
// package org.allbinary.game.layer
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDSoftJoystickAnimationBehavior

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "touchMotionGestureFactory", jr.call_static("TouchMotionGestureFactory", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m4__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_animation_interface_factory_interface_array] = jargs
        let l_indexed_animation_array = jr.call_super("GDAnimationBehaviorBase", this, "init_2", [l_gd_object, l_animation_interface_factory_interface_array])
        let l_simultaneous_compound_indexed_animation = jr.aget(l_indexed_animation_array, jr.JInt(0))
        let l_animation = jr.aget(jr.call(l_simultaneous_compound_indexed_animation, "getAnimationInterfaceArray_0", []), jr.JInt(1))
        case jr.truth(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "isFingerControls_0", [])) {
            True -> {
            jr.call(l_animation, "setDx_1", [jr.shr(jr.get_field(l_gd_object, "width"), jr.JInt(2))])
            jr.call(l_animation, "setDy_1", [jr.shr(jr.get_field(l_gd_object, "height"), jr.JInt(2))])
            Nil
        }
            False -> Nil
        }
        jr.set_field(this, "initialX", jr.as_i(jr.call(l_animation, "getDx_0", [])))
        jr.set_field(this, "initialY", jr.as_i(jr.call(l_animation, "getDy_0", [])))
    l_indexed_animation_array
}

fn c1_m5__set(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_game_layer, l_gd_object] = jargs
        let l_simultaneous_compound_indexed_animation = jr.aget(jr.call(l_game_layer, "getIndexedAnimationInterfaceArray_0", []), jr.JInt(0))
        let l_animation = jr.aget(jr.call(l_simultaneous_compound_indexed_animation, "getAnimationInterfaceArray_0", []), jr.JInt(1))
        let l_soft_joystick_interface = l_gd_object
        let l_point = jr.call(l_soft_joystick_interface, "getPoint_0", [])
        case jr.truth(jr.eq(l_point, jr.get_field(jr.call_static("PointFactory", "getInstance_0", []), "ZERO_ZERO"))) {
            True -> {
            jr.call(l_animation, "setDx_1", [jr.get_field(this, "initialX")])
            jr.call(l_animation, "setDy_1", [jr.get_field(this, "initialY")])
            Nil
        }
            False -> {
            jr.call(l_animation, "setDx_1", [jr.sub(jr.sub(jr.call(l_point, "getX_0", []), jr.call(l_game_layer, "getXP_0", [])), jr.shr(jr.call(l_game_layer, "getWidth_0", []), jr.JInt(2)))])
            jr.call(l_animation, "setDy_1", [jr.sub(jr.sub(jr.call(l_point, "getY_0", []), jr.call(l_game_layer, "getYP_0", [])), jr.shr(jr.call(l_game_layer, "getHeight_0", []), jr.JInt(2)))])
            Nil
        }
        }
    jr.JNull
}

fn c1_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDAnimationBehaviorBase", this, [])
    c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDSoftJoystickAnimationBehavior",
        "org.allbinary.game.layer.GDSoftJoystickAnimationBehavior",
        "GDAnimationBehaviorBase",
        [],
        False,
        [#("touchMotionGestureFactory", jr.JNull), #("initialX", jr.JInt(0)), #("initialY", jr.JInt(0))],
        [],
        [
            jr.Method("init_2", ["GDObject", "AnimationInterfaceFactoryInterfaceArr"], False, c1_m4__init), 
            jr.Method("set_2", ["GDGameLayer", "GDObject"], False, c1_m5__set), 
            jr.Method("jinit_0", [], False, c1_jinit)],
        c1_jfields,
        c1_jclinit,
    )
}

