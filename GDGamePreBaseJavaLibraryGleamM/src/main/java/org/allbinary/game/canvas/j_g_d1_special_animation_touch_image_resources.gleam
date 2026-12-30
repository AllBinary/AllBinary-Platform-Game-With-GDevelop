// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationTouchImageResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "imageScaleUtil", jr.call_static("ImageScaleUtil", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationTouchImageResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationTouchImageResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationTouchImageResources", "instance", jr.new("GD1SpecialAnimationTouchImageResources", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationTouchImageResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimationTouchImageResources", "instance")
}

fn c1_m10__validatesprites(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name, l_resource_array, l_image_array] = jargs
        let l_common_seps = jr.call_static("CommonSeps", "getInstance_0", [])
        let l_size = jr.as_i(jr.alen(l_image_array))
        let l_image = jr.cell(jr.JNull)
        {
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index), l_size) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
            jr.set(l_image, jr.aget(l_image_array, jr.get(l_index)))
            case jr.truth(case jr.truth(jr.gt(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", []))) { True -> jr.ne(jr.rem(jr.call(jr.get(l_image), "getWidth_0", []), jr.call(jr.get(l_image), "getHeight_0", [])), jr.JInt(0)) False -> jr.JBool(False) }) {
                True -> {
                jr.call(jr.get_inherited(this, "GD1SpecialAnimationTouchImageResources", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "appendint_1", [jr.get(l_index)]), "append_1", [l_name]), "appendint_1", [jr.call(jr.get(l_image), "getWidth_0", [])]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.call(jr.get(l_image), "getHeight_0", [])]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationTouchImageResources", "commonStrings"), "PROCESS"), jr.new("Exception", [])])
                Nil
            }
                False -> Nil
            }
            Nil
        })
            Nil
        }
    jr.JNull
}

fn c1_jinit9(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD1SpecialAnimationTouchImageResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationTouchImageResources", "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationTouchImageResources", "commonStrings"), "CONSTRUCTOR")])
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        let l_hash_table = jr.call(jr.get_field(this, "imageCache"), "getHashtableP_0", [])
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_size = jr.as_i(jr.JInt(0))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationTouchImageResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationTouchImageResources",
        "SpecialAnimation",
        [],
        False,
        [#("imageCopyUtil", jr.JNull), #("imageScaleUtil", jr.JNull), #("imageCache", jr.JNull), #("gdResources", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("validateSprites_3", ["String", "StringArr", "MidpImageArr"], False, c1_m10__validatesprites), 
            jr.Method("jinit_0", [], False, c1_jinit9)],
        c1_jfields,
        c1_jclinit,
    )
}


