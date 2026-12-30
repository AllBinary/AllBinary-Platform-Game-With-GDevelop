// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD0SpecialAnimationExternalObjectEventGDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "nullUtil", jr.call_static("NullUtil", "getInstance_0", []))
    jr.set_field(this, "arrayUtil", jr.call_static("ArrayUtil", "getInstance_0", []))
    jr.set_field(this, "gameTickDisplayInfoSingleton", jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", []))
    jr.set_field(this, "smallIntegerSingletonFactory", jr.call_static("SmallIntegerSingletonFactory", "getInstance_0", []))
    jr.set_field(this, "objectStrings", jr.call_static("GDObjectStrings", "getInstance_0", []))
    jr.set_field(this, "gdUtil", jr.call_static("GDUtil", "getInstance_0", []))
    jr.set_field(this, "gameGlobals", jr.call_static("GDGameGlobals", "getInstance_0", []))
    jr.set_field(this, "gdExtensionGDNodes", jr.call_static("GDExtensionGDNodes", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD0SpecialAnimationExternalObjectEventGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationExternalObjectEventGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD0SpecialAnimationExternalObjectEventGDNodes", "instance", jr.new("GD0SpecialAnimationExternalObjectEventGDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD0SpecialAnimationExternalObjectEventGDNodes", "instance")
}

fn c1_jinit13(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationExternalObjectEventGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD0SpecialAnimationExternalObjectEventGDNodes",
        "org.allbinary.game.canvas.GD0SpecialAnimationExternalObjectEventGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("stringUtil", jr.JNull), #("nullUtil", jr.JNull), #("arrayUtil", jr.JNull), #("gameTickDisplayInfoSingleton", jr.JNull), #("smallIntegerSingletonFactory", jr.JNull), #("objectStrings", jr.JNull), #("gdUtil", jr.JNull), #("gameGlobals", jr.JNull), #("gdExtensionGDNodes", jr.JNull), #("globals", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit13)],
        c1_jfields,
        c1_jclinit,
    )
}


