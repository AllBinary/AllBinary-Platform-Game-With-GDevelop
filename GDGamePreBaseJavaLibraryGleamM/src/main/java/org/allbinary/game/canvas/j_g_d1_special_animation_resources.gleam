// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "BACKGROUND_IMAGE_ARRAY_NAME", jr.JStr("Background_image_array"))
    jr.set_field(this, "BACKGROUND_ANIMATION_NAME", jr.JStr("Background_animation"))
    jr.set_field(this, "BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JStr("Background_procedural_animation"))
    jr.set_field(this, "BACKGROUND_RECTANGLE_NAME", jr.JStr("Background_rectangle"))
    jr.set_field(this, "TITLE_IMAGE_ARRAY_NAME", jr.JStr("Title_image_array"))
    jr.set_field(this, "TITLE_ANIMATION_NAME", jr.JStr("Title_animation"))
    jr.set_field(this, "TITLE_PROCEDURAL_ANIMATION_NAME", jr.JStr("Title_procedural_animation"))
    jr.set_field(this, "TITLE_RECTANGLE_NAME", jr.JStr("Title_rectangle"))
    jr.set_field(this, "INSTRUCTION1_IMAGE_ARRAY_NAME", jr.JStr("Instruction1_image_array"))
    jr.set_field(this, "INSTRUCTION1_ANIMATION_NAME", jr.JStr("Instruction1_animation"))
    jr.set_field(this, "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction1_procedural_animation"))
    jr.set_field(this, "INSTRUCTION1_RECTANGLE_NAME", jr.JStr("Instruction1_rectangle"))
    jr.set_field(this, "INSTRUCTION2_IMAGE_ARRAY_NAME", jr.JStr("Instruction2_image_array"))
    jr.set_field(this, "INSTRUCTION2_ANIMATION_NAME", jr.JStr("Instruction2_animation"))
    jr.set_field(this, "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction2_procedural_animation"))
    jr.set_field(this, "INSTRUCTION2_RECTANGLE_NAME", jr.JStr("Instruction2_rectangle"))
    jr.set_field(this, "INSTRUCTION1B_IMAGE_ARRAY_NAME", jr.JStr("Instruction1b_image_array"))
    jr.set_field(this, "INSTRUCTION1B_ANIMATION_NAME", jr.JStr("Instruction1b_animation"))
    jr.set_field(this, "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", jr.JStr("Instruction1b_procedural_animation"))
    jr.set_field(this, "INSTRUCTION1B_RECTANGLE_NAME", jr.JStr("Instruction1b_rectangle"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationResources", "instance", jr.new("GD1SpecialAnimationResources", []))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimationResources", "instance")
}

fn c1_jinit3(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationResources",
        "SpecialAnimation",
        [],
        False,
        [#("BACKGROUND_IMAGE_ARRAY_NAME", jr.JNull), #("BACKGROUND_ANIMATION_NAME", jr.JNull), #("BACKGROUND_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("BACKGROUND_RECTANGLE_NAME", jr.JNull), #("TITLE_IMAGE_ARRAY_NAME", jr.JNull), #("TITLE_ANIMATION_NAME", jr.JNull), #("TITLE_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("TITLE_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION1_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION1_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION2_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION2_ANIMATION_NAME", jr.JNull), #("INSTRUCTION2_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION2_RECTANGLE_NAME", jr.JNull), #("INSTRUCTION1B_IMAGE_ARRAY_NAME", jr.JNull), #("INSTRUCTION1B_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME", jr.JNull), #("INSTRUCTION1B_RECTANGLE_NAME", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit3)],
        c1_jfields,
        c1_jclinit,
    )
}


