// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class()]
}

// class GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m3__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "initImageCache_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m4__initimagecache(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            let l_portion = jr.as_i(jr.JInt(120))
            let l_loading_string = jr.concat(jr.call_inherited(this, "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory", "toString_0", []), jr.JStr(" Loading: "))
            let l_index = jr.cell(jr.as_i(jr.JInt(0)))
            let l_progress_canvas = jr.call_static("ProgressCanvasFactory", "getInstance_0", [])
            jr.call(l_progress_canvas, "addNormalPortion_2", [l_portion, jr.concat(l_loading_string, jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True))])
            jr.call(this, "addRectangles_0", [])
            jr.call(l_progress_canvas, "addNormalPortion_2", [l_portion, jr.concat(l_loading_string, jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True))])
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m5__isloadinglevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(case jr.truth(jr.gt(l_level, jr.JInt(0))) { True -> jr.lt(l_level, jr.sub(jr.get_static("Integer", "MAX_VALUE"), jr.JInt(100))) False -> jr.JBool(False) }) {
            True -> {
            jr.ret(jr.JBool(True))
            Nil
        }
            False -> {
            jr.ret(jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "isLoadingLevel_1", [l_level]))
            Nil
        }
        }
        jr.JNull
    })
}

fn c1_m6__isfeature(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.method(fn() {
            let l_features = jr.call_static("Features", "getInstance_0", [])
            case jr.truth(case jr.truth(case jr.truth(jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_GRAPHICS")])) { True -> jr.call(l_features, "isFeature_1", [jr.get_field(jr.call_static("GraphicsFeatureFactory", "getInstance_0", []), "IMAGE_TO_ARRAY_GRAPHICS")]) False -> jr.JBool(False) }) { True -> jr.not(jr.call(l_features, "isDefault_1", [jr.get_field(jr.call_static("OpenGLFeatureFactory", "getInstance_0", []), "OPENGL")])) False -> jr.JBool(False) }) {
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

fn c1_m7__addrectangles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit2(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_name] = jargs
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [l_name, jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GDGameImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [],
        [#("DEFAULT_IMAGE_ANIMATIONS", jr.JStr("Image Animations"))],
        [
            jr.Method("init_1", ["int"], False, c1_m3__init), 
            jr.Method("initImageCache_2", ["ImageCache", "int"], False, c1_m4__initimagecache), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m5__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m6__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m7__addrectangles), 
            jr.Method("jinit_1", ["String"], False, c1_jinit2)],
        c1_jfields,
        c1_jclinit,
    )
}

