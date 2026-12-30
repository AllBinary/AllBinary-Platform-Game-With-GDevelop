// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationExternalLayoutGDNodes

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "layoutNameList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "layoutGDNodeList", jr.new("BasicArrayListD", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationExternalLayoutGDNodes", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationExternalLayoutGDNodes", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationExternalLayoutGDNodes", "instance", jr.new("GD1SpecialAnimationExternalLayoutGDNodes", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationExternalLayoutGDNodes", "instance")
}

fn c1_m6__createspecialanimationimageresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GD1SpecialAnimationImageResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "logUtil"), "put_4", [jr.concat(jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "EXCEPTION_LABEL"), jr.JStr("GD1SpecialAnimationImageResources")), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_m7__createspecialanimationgdresources(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            jr.try_catch(fn() {
            jr.ret(jr.call_static("GD1SpecialAnimationGDResources", "getInstanceOrCreate_0", []))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.ret(jr.JNull)
        jr.JNull
    })
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.try_catch(fn() {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "CONSTRUCTOR")])
            let l_image_resources = jr.call(this, "createSpecialAnimationImageResources_0", [])
            let l_resources = jr.call(this, "createSpecialAnimationGDResources_0", [])
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "CONSTRUCTOR")])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationExternalLayoutGDNodes", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationExternalLayoutGDNodes",
        "org.allbinary.game.canvas.GD1SpecialAnimationExternalLayoutGDNodes",
        "SpecialAnimation",
        [],
        False,
        [#("globals", jr.JNull), #("layoutNameList", jr.JNull), #("layoutGDNodeList", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstance_0", [], True, c1_m2__getinstance), 
            jr.Method("createSpecialAnimationImageResources_0", [], False, c1_m6__createspecialanimationimageresources), 
            jr.Method("createSpecialAnimationGDResources_0", [], False, c1_m7__createspecialanimationgdresources), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}


