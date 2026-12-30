// Generated Code Do Not Modify
// package org.allbinary.animation.compound
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class ScrollBarAnimationInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "scaleProperties", jr.get_static("ScaleProperties", "instance"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m5__createarray(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_size] = jargs
    let l_size = jr.as_i(l_size)
    jr.new_array("L", 1, [l_size])
}

fn c1_m6__createanimation(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_animation_interface_array] = jargs
    jr.new("ScrollBarAnimation", [l_animation_interface_array, jr.get_field(jr.get_field(this, "scaleProperties"), "scaleWidth"), jr.get_field(jr.get_field(this, "scaleProperties"), "scaleHeight"), jr.call(jr.get_inherited(this, "ScrollBarAnimationInterfaceFactory", "animationBehaviorFactory"), "getOrCreateInstance_0", [])])
}

fn c1_m7__setinitialscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_properties] = jargs
        jr.set_field(this, "scaleProperties", l_scale_properties)
    jr.JNull
}

fn c1_jinit4(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_basic_animation_interface_factory_interface_array, l_width, l_height, l_animation_behavior_factory] = jargs
    let l_width = jr.as_i(l_width)
    let l_height = jr.as_i(l_height)
        jr.super_init("CompoundAnimationInterfaceFactory", this, [l_basic_animation_interface_factory_interface_array, l_animation_behavior_factory])
        c1_jfields(this)
        jr.set_field(this, "width", jr.as_i(l_width))
        jr.set_field(this, "height", jr.as_i(l_height))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "ScrollBarAnimationInterfaceFactory",
        "org.allbinary.animation.compound.ScrollBarAnimationInterfaceFactory",
        "CompoundAnimationInterfaceFactory",
        [],
        False,
        [#("width", jr.JInt(0)), #("height", jr.JInt(0)), #("scaleProperties", jr.JNull)],
        [],
        [
            jr.Method("createArray_1", ["int"], False, c1_m5__createarray), 
            jr.Method("createAnimation_1", ["AnimationArr"], False, c1_m6__createanimation), 
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c1_m7__setinitialscale), 
            jr.Method("jinit_4", ["AnimationInterfaceFactoryInterfaceArr", "int", "int", "AnimationBehaviorFactory"], False, c1_jinit4)],
        c1_jfields,
        c1_jclinit,
    )
}

