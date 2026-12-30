// Generated Code Do Not Modify
// package org.allbinary.animation.image
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class()]
}

// class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "stringUtil", jr.call_static("StringUtil", "getInstance_0", []))
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "scale", jr.as_f(jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")))
    jr.set_field(this, "halfScale", jr.as_f(jr.div(jr.get_field(this, "scale"), jr.JFloat(2.0))))
    jr.set_field(this, "scaleTouchButtons", jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getGameScale_3", [jr.JFloat(1.0), jr.JFloat(1.0), jr.JFloat(1.0)])))
    jr.set_field(this, "animationScale", jr.as_i(jr.JInt(1)))
    jr.set_field(this, "NaN", jr.as_i(jr.JInt(0)))
    jr.set_field(this, "angleIncrement", jr.as_s(jr.JInt(1)))
    jr.set_field(this, "sequenceArray", jr.array_of("I", [jr.JInt(-1)]))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c1_m9__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
        jr.call(this, "init_2", [jr.call_static("ImageCacheFactory", "getInstance_0", []), l_level])
    jr.JNull
}

fn c1_m10__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache, l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "isInitialized_0", [])) {
            True -> {
            jr.ret(jr.JNull)
            Nil
        }
            False -> Nil
        }
            jr.try_catch(fn() {
            let l_game_tick_display_info_singleton = jr.call_static("GameTickDisplayInfoSingleton", "getInstance_0", [])
            jr.call(this, "addBackgroundSpriteAnimations_1", [l_image_cache])
            jr.call(this, "addTitleTextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction1TextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction2TextObjectAnimations_1", [l_image_cache])
            jr.call(this, "addInstruction1bTextObjectAnimations_1", [l_image_cache])
            jr.call(jr.new("GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", [jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getHashtable_0", []), jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleHashtable_0", []), jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "getRectangleArrayOfArraysHashtable_0", [])]), "init_1", [jr.JInt(-1)])
            Nil
        }, [#(["Exception"], fn(l_e) { {
            jr.call(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "put_4", [jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "EXCEPTION"), this, jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "CONSTRUCTOR"), l_e])
            Nil
        } })], fn() { Nil })
            jr.call_super("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, "init_1", [l_level])
        jr.JNull
    })
}

fn c1_m14__addbackgroundspriteanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
        let l__background_image_array = jr.call(jr.call(l_image_cache, "getHashtableP_0", []), "get_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_IMAGE_ARRAY_NAME")])
        case jr.truth(jr.eq(l__background_image_array, jr.JNull)) {
            True -> {
            jr.throw(jr.new("Exception", [jr.JStr("BackgroundImageArray was null (This happens 1 time during the initial loading)")]))
            Nil
        }
            False -> {
            jr.call(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "logUtil"), "putF_3", [jr.JStr("BackgroundImageArray found"), this, jr.get_field(jr.get_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "commonStrings"), "INIT")])
            Nil
        }
        }
        let l__background_animation_interface_factory_interface_array = jr.array_of("L", [jr.new_with("GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1", this, [], [jr.JInt(2), jr.JInt(0), jr.new("AllBinaryJ2SEImageRotationAnimationFactory", [jr.aget(l__background_image_array, jr.JInt(0)), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getWidth_0", []), jr.call(jr.aget(l__background_image_array, jr.JInt(0)), "getHeight_0", []), jr.get_field(this, "angleIncrement"), jr.new("IndexedAnimationBehaviorFactory", [jr.JInt(1), jr.JInt(1000)]), jr.JBool(True)])])])
        let l__background_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__background_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__background_procedural_animation_interface_factory_interface_array])])
        let l__background_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.JInt(1077), jr.JInt(557)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_RECTANGLE_NAME"), l__background_layer_info])
        let l_rectangle_array_of_arrays = jr.new_array("L", 2, [jr.JInt(1), jr.JInt(360)])
        let l_hack_scale = jr.as_f(jr.get_field(this, "scale"))
        let l__background1_collision_mask = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale)), jr.to_i(jr.mul(jr.JFloat(0.0), l_hack_scale))]), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(2250), jr.JInt(0))), l_hack_scale)), jr.to_i(jr.mul(jr.to_f(jr.sub(jr.JInt(1500), jr.JInt(0))), l_hack_scale))])
        {
            let l_index2 = jr.cell(jr.as_i(jr.JInt(0)))
            jr.for_simple(fn() { jr.lt(jr.get(l_index2), jr.JInt(1)) }, fn() { jr.incr(fn() { jr.get(l_index2) }, fn(jv) { jr.set(l_index2, jv) }, 1, True) Nil }, fn() {
            {
                let l_index = jr.cell(jr.as_i(jr.JInt(0)))
                jr.for_simple(fn() { jr.lt(jr.get(l_index), jr.JInt(360)) }, fn() { jr.incr(fn() { jr.get(l_index) }, fn(jv) { jr.set(l_index, jv) }, 1, True) Nil }, fn() {
                jr.aset(jr.aget(l_rectangle_array_of_arrays, jr.get(l_index2)), jr.get(l_index), l__background1_collision_mask)
                Nil
            })
                Nil
            }
            Nil
        })
            Nil
        }
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangleArrayOfArrays_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME"), l_rectangle_array_of_arrays])
    jr.JNull
}

fn c1_m15__addtitletextobjectanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
        let l__title_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(34), jr.JInt(3)), jr.JInt(2)))
        let l__title_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Mini Space Invaders"), l__title_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__title_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__title_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__title_procedural_animation_interface_factory_interface_array])])
        let l__title_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__title_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__title_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_RECTANGLE_NAME"), l__title_layer_info])
    jr.JNull
}

fn c1_m16__addinstruction1textobjectanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction1_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__instruction1_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), l__instruction1_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction1_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction1_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction1_procedural_animation_interface_factory_interface_array])])
        let l__instruction1_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction1_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction1_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_RECTANGLE_NAME"), l__instruction1_layer_info])
    jr.JNull
}

fn c1_m17__addinstruction2textobjectanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction2_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(28), jr.JInt(3)), jr.JInt(2)))
        let l__instruction2_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Touch or press any key to start."), l__instruction2_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction2_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction2_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction2_procedural_animation_interface_factory_interface_array])])
        let l__instruction2_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction2_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction2_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_RECTANGLE_NAME"), l__instruction2_layer_info])
    jr.JNull
}

fn c1_m18__addinstruction1btextobjectanimations(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_image_cache] = jargs
        let l__instruction1b_text_animation_size = jr.as_i(jr.div(jr.mul(jr.JInt(20), jr.JInt(3)), jr.JInt(2)))
        let l__instruction1b_animation_interface_factory_interface_array = jr.array_of("L", [jr.new("CustomTextAnimationFactory", [jr.JStr("Mobile - Use touch controls"), l__instruction1b_text_animation_size, jr.call_static("AnimationBehaviorFactory", "getInstance_0", [])])])
        let l__instruction1b_procedural_animation_interface_factory_interface_array = jr.new_array("L", 1, [jr.JInt(0)])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_ANIMATION_NAME"), jr.new("AnimationInterfaceFactoryInterfaceComposite", [l__instruction1b_animation_interface_factory_interface_array])])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "add_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME"), jr.new("BaseAnimationInterfaceFactoryInterfaceComposite", [l__instruction1b_procedural_animation_interface_factory_interface_array])])
        let l__instruction1b_layer_info = jr.new("GameRectangle", [jr.call(jr.get_field(this, "pointFactory"), "createXY_2", [jr.JInt(0), jr.JInt(0)]), jr.mul(l__instruction1b_text_animation_size, jr.sub(jr.JInt(12), jr.JInt(1))), l__instruction1b_text_animation_size])
        jr.call_inherited(this, "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", "addRectangle_2", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_RECTANGLE_NAME"), l__instruction1b_layer_info])
    jr.JNull
}

fn c1_m19__isloadinglevel(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_level] = jargs
    let l_level = jr.as_i(l_level)
    jr.method(fn() {
            case jr.truth(jr.eq(l_level, jr.call(jr.get_field(jr.call_static("ResourceLoadingLevelFactory", "getInstance_0", []), "LOAD_GAME"), "getLevel_0", []))) {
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

fn c1_m20__isfeature(this: jr.V, jargs: List(jr.V)) -> jr.V {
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

fn c1_m21__addrectangles(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.JNull
}

fn c1_jinit8(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("BaseResourceAnimationInterfaceFactoryInterfaceFactory", this, [jr.JStr("Game Image Animations"), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", []), jr.call(jr.call_static("StdUtil", "getInstance_0", []), "createHashtable_0", [])])
        c1_jfields(this)
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory",
        "BaseResourceAnimationInterfaceFactoryInterfaceFactory",
        [],
        False,
        [#("stringUtil", jr.JNull), #("pointFactory", jr.JNull), #("specialAnimationResources", jr.JNull), #("scale", jr.JFloat(0.0)), #("halfScale", jr.JFloat(0.0)), #("scaleTouchButtons", jr.JFloat(0.0)), #("animationScale", jr.JInt(0)), #("NaN", jr.JInt(0)), #("angleIncrement", jr.JShort(0)), #("sequenceArray", jr.JNull)],
        [],
        [
            jr.Method("init_1", ["int"], False, c1_m9__init), 
            jr.Method("init_2", ["ImageCache", "int"], False, c1_m10__init), 
            jr.Method("addBackgroundSpriteAnimations_1", ["ImageCache"], False, c1_m14__addbackgroundspriteanimations), 
            jr.Method("addTitleTextObjectAnimations_1", ["ImageCache"], False, c1_m15__addtitletextobjectanimations), 
            jr.Method("addInstruction1TextObjectAnimations_1", ["ImageCache"], False, c1_m16__addinstruction1textobjectanimations), 
            jr.Method("addInstruction2TextObjectAnimations_1", ["ImageCache"], False, c1_m17__addinstruction2textobjectanimations), 
            jr.Method("addInstruction1bTextObjectAnimations_1", ["ImageCache"], False, c1_m18__addinstruction1btextobjectanimations), 
            jr.Method("isLoadingLevel_1", ["int"], False, c1_m19__isloadinglevel), 
            jr.Method("isFeature_0", [], False, c1_m20__isfeature), 
            jr.Method("addRectangles_0", [], False, c1_m21__addrectangles), 
            jr.Method("jinit_0", [], False, c1_jinit8)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m1__setinitialscale(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_scale_properties] = jargs
                let l_scale_properties1 = jr.new("ScaleProperties", [])
                jr.set_field(l_scale_properties1, "shouldScale", jr.get_field(l_scale_properties, "shouldScale"))
                jr.set_field(l_scale_properties1, "scaleX", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleX"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleY", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleY"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleWidth", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleWidth"), jr.JInt(116)), jr.JInt(100)))
                jr.set_field(l_scale_properties1, "scaleHeight", jr.div(jr.mul(jr.get_field(l_scale_properties, "scaleHeight"), jr.JInt(116)), jr.JInt(100)))
                jr.call_super("LazyImageRotationAnimationFactory", this, "setInitialScale_1", [l_scale_properties1])
    jr.JNull
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("LazyImageRotationAnimationFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory$1",
        "LazyImageRotationAnimationFactory",
        [],
        False,
        [#("jouter", jr.JNull)],
        [],
        [
            jr.Method("setInitialScale_1", ["ScaleProperties"], False, c2_m1__setinitialscale), 
            jr.Method("jinit_3", ["Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}


