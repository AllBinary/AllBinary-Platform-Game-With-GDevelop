// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m8__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            let l__na_n = jr.as_i(jr.JInt(0))
            let l_angle_increment = jr.as_s(jr.JInt(1))
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m10__isloadinglevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.JInt(1))) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> Nil
        }
            jr.ret(jr.JBool(False))
        jr.JNull
    })
}

fn c1_m11__isfeature(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            let l_graphics_feature_factory = jr.call_static("GraphicsFeatureFactory", "getInstance_0", [])
            let l_open_g_l_feature_factory = jr.call_static("OpenGLFeatureFactory", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_GRAPHICS")])) { True -> jr.call(l_features, "isFeature_1", [jr.get_field(l_graphics_feature_factory, "IMAGE_TO_ARRAY_GRAPHICS")]) False -> jr.JBool(False) }) { True -> jr.call(l_features, "isDefault_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL")]) False -> jr.JBool(False) }) { True -> case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_2D_AND_3D")])) { True -> jr.JBool(True) False -> jr.call(l_features, "isFeature_1", [jr.get_field(l_open_g_l_feature_factory, "OPENGL_3D")]) } False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.JBool(False))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m12__addrectangles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit7(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable] = jargs
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), l_hashtable, l_rectangle_hashtable, l_rectangle_array_hashtable])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0))],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m8__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m9__init), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m10__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m11__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m12__addrectangles), 
            jr.Method("jinit_3", ["ABHashtable", "ABHashtable", "ABHashtable"], False, c1_jinit7)],
        c1_jfields,
        c1_jclinit,
    )
}


