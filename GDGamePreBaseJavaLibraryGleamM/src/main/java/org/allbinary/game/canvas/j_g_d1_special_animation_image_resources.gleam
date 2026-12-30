// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1SpecialAnimationImageResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "imageCopyUtil", jr.call_static("ImageCopyUtil", "getInstance_0", []))
    jr.set_field(this, "imageScaleUtil", jr.call_static("ImageScaleUtil", "getInstance_0", []))
    jr.set_field(this, "imageCache", jr.call_static("ImageCacheFactory", "getInstance_0", []))
    jr.set_field(this, "gdResources", jr.call_static("GDResources", "getInstance_0", []))
    jr.set_field(this, "platformAssetManager", jr.call_static("PlatformAssetManager", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationImageResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationImageResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationImageResources", "instance", jr.new("GD1SpecialAnimationImageResources", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationImageResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimationImageResources", "instance")
}

fn c1_m12__backgroundwidth(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getWidth_0", []))
}

fn c1_m13__backgroundheight(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_index] = jargs
    let l_index = jr.as_i(l_index)
    jr.as_i(jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), l_index), "getHeight_0", []))
}

fn c1_m20__validatesprites(this: jr.V, jargs: List(jr.V)) -> jr.V {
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
                jr.call(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "logUtil"), "put_4", [jr.call(jr.call(jr.call(jr.call(jr.call(jr.call(jr.new("StringMaker", []), "appendint_1", [jr.get(l_index)]), "append_1", [l_name]), "appendint_1", [jr.call(jr.get(l_image), "getWidth_0", [])]), "append_1", [jr.get_field(l_common_seps, "COLON")]), "appendint_1", [jr.call(jr.get(l_image), "getHeight_0", [])]), "toString_0", []), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "PROCESS"), jr.new("Exception", [])])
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

fn c1_jinit19(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationImageResources", "commonStrings"), "CONSTRUCTOR")])
        let l_point_factory = jr.call_static("PointFactory", "getInstance_0", [])
        let l_hash_table = jr.call(jr.get_field(this, "imageCache"), "getHashtableP_0", [])
        let l_scale = jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale"))
        let l_scale_layout = jr.as_i(jr.JInt(1))
        let l_scale_touch_buttons = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)]))
        let l_size = jr.as_i(jr.JInt(0))
        jr.set_field(this, "BackgroundResourceArray", jr.array_of("L", [jr.get_field(jr.get_field(this, "gdResources"), "BG_2")]))
        let l__background_image0 = jr.call(jr.get_field(this, "imageCache"), "getWithKey_1", [jr.aget(jr.get_field(this, "BackgroundResourceArray"), jr.JInt(0))])
        jr.set_field(this, "BackgroundImageArray", jr.array_of("L", [l__background_image0]))
        jr.call(l_hash_table, "put_2", [jr.get_field(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "BACKGROUND_IMAGE_ARRAY_NAME"), jr.get_field(this, "BackgroundImageArray")])
        jr.set_field(this, "BackgroundRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(jr.get_field(this, "BackgroundImageArray"), jr.JInt(0)), "getHeight_0", [])]))
        jr.set_field(this, "TitleRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction1Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction2Rectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
        jr.set_field(this, "Instruction1bRectangle", jr.new("GameRectangle", [jr.get_field(l_point_factory, "ZERO_ZERO"), jr.JInt(0), jr.JInt(0)]))
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationImageResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationImageResources",
        "SpecialAnimation",
        [],
        False,
        [#("imageCopyUtil", jr.JNull), #("imageScaleUtil", jr.JNull), #("imageCache", jr.JNull), #("gdResources", jr.JNull), #("platformAssetManager", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull), #("BackgroundRectangle", jr.JNull), #("BackgroundImageArray", jr.JNull), #("BackgroundResourceArray", jr.JNull), #("TitleRectangle", jr.JNull), #("Instruction1Rectangle", jr.JNull), #("Instruction2Rectangle", jr.JNull), #("Instruction1bRectangle", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("BackgroundWidth_1", ["int"], False, c1_m12__backgroundwidth), 
            jr.Method("BackgroundHeight_1", ["int"], False, c1_m13__backgroundheight), 
            jr.Method("validateSprites_3", ["String", "StringArr", "MidpImageArr"], False, c1_m20__validatesprites), 
            jr.Method("jinit_0", [], False, c1_jinit19)],
        c1_jfields,
        c1_jclinit,
    )
}


