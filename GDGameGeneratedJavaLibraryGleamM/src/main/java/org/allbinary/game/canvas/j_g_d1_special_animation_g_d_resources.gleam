// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -> List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GD1SpecialAnimationGDResources

fn c1_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD1SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD1SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.new("GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", []))
    jr.set_field(this, "BackgroundGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "TitleGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "Instruction1GDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "Instruction2GDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "Instruction1bGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -> jr.V {
    jr.set_static("GD1SpecialAnimationGDResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -> jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationGDResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -> {
            jr.set_static("GD1SpecialAnimationGDResources", "instance", jr.new("GD1SpecialAnimationGDResources", []))
            Nil
        }
            False -> Nil
        }
    jr.get_static("GD1SpecialAnimationGDResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.get_static("GD1SpecialAnimationGDResources", "instance")
}

fn c1_jinit35(this: jr.V, jargs: List(jr.V)) -> jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "commonStrings"), "CONSTRUCTOR")])
        let l_scale = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getScaleThreed_1", [jr.get_field(jr.call_static("GD1LayoutUtil", "getInstance_0", []), "scale")]))
        jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "init_1", [jr.JInt(1)])
        let l_color_as_int = jr.cell(jr.as_i(jr.JInt(0)))
        let l_basic_color = jr.cell(jr.JNull)
        let l_size = jr.as_i(jr.JInt(0))
        let l_animation_interface_factory_interface_composite1 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME")])
        jr.set_field(this, "BackgroundAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite1, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite1 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite1, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BackgroundLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_RECTANGLE_NAME")]))
        jr.set_field(this, "BackgroundRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME")]))
        let l__background_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "BackgroundGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BackgroundGroupInterface")]), l__background_behavior_list, jr.get_field(this, "BackgroundAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BackgroundLayerInfo"), jr.get_field(this, "BackgroundRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite2 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_ANIMATION_NAME")])
        jr.set_field(this, "TitleAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite2, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite2 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "TitleProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite2, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "TitleLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_RECTANGLE_NAME")]))
        jr.set_field(this, "TitleRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "TITLE_ANIMATION_NAME")]))
        let l__title_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(178), jr.JInt(0), jr.JInt(0)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__title_custom_text_animation_factory = jr.aget(jr.get_field(this, "TitleAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__title_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "TitleLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__title_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "TitleLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__title_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "TitleGDGameLayerFactory", jr.new_with("GD1SpecialAnimationGDResources$1", this, [#("jc_TitleCustomTextAnimationFactory", l__title_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "TitleGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "TitleGroupInterface")]), l__title_behavior_list, jr.get_field(this, "TitleAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "TitleProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "TitleLayerInfo"), jr.get_field(this, "TitleRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite3 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_ANIMATION_NAME")])
        jr.set_field(this, "Instruction1AnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite3, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite3 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite3, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Instruction1LayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_RECTANGLE_NAME")]))
        jr.set_field(this, "Instruction1RectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1_ANIMATION_NAME")]))
        let l__instruction1_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(250), jr.JInt(251), jr.JInt(133)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__instruction1_custom_text_animation_factory = jr.aget(jr.get_field(this, "Instruction1AnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__instruction1_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "Instruction1LayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__instruction1_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "Instruction1LayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__instruction1_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "Instruction1GDGameLayerFactory", jr.new_with("GD1SpecialAnimationGDResources$2", this, [#("jc_Instruction1CustomTextAnimationFactory", l__instruction1_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Instruction1GDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "Instruction1GroupInterface")]), l__instruction1_behavior_list, jr.get_field(this, "Instruction1AnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction1LayerInfo"), jr.get_field(this, "Instruction1RectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite4 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_ANIMATION_NAME")])
        jr.set_field(this, "Instruction2AnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite4, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite4 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite4, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Instruction2LayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_RECTANGLE_NAME")]))
        jr.set_field(this, "Instruction2RectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION2_ANIMATION_NAME")]))
        let l__instruction2_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(145), jr.JInt(218), jr.JInt(76)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__instruction2_custom_text_animation_factory = jr.aget(jr.get_field(this, "Instruction2AnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__instruction2_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "Instruction2LayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__instruction2_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "Instruction2LayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__instruction2_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "Instruction2GDGameLayerFactory", jr.new_with("GD1SpecialAnimationGDResources$3", this, [#("jc_Instruction2CustomTextAnimationFactory", l__instruction2_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Instruction2GDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "Instruction2GroupInterface")]), l__instruction2_behavior_list, jr.get_field(this, "Instruction2AnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction2LayerInfo"), jr.get_field(this, "Instruction2RectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite5 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_ANIMATION_NAME")])
        jr.set_field(this, "Instruction1bAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite5, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite5 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite5, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Instruction1bLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_RECTANGLE_NAME")]))
        jr.set_field(this, "Instruction1bRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INSTRUCTION1B_ANIMATION_NAME")]))
        let l__instruction1b_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(250), jr.JInt(251), jr.JInt(133)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__instruction1b_custom_text_animation_factory = jr.aget(jr.get_field(this, "Instruction1bAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__instruction1b_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "Instruction1bLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__instruction1b_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "Instruction1bLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__instruction1b_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "Instruction1bGDGameLayerFactory", jr.new_with("GD1SpecialAnimationGDResources$4", this, [#("jc_Instruction1bCustomTextAnimationFactory", l__instruction1b_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Instruction1bGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "Instruction1bGroupInterface")]), l__instruction1b_behavior_list, jr.get_field(this, "Instruction1bAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Instruction1bLayerInfo"), jr.get_field(this, "Instruction1bRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD1SpecialAnimationGDResources", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGDResources",
        "org.allbinary.game.canvas.GD1SpecialAnimationGDResources",
        "SpecialAnimation",
        [],
        False,
        [#("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("globals", jr.JNull), #("specialAnimationResources", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull), #("BackgroundAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BackgroundLayerInfo", jr.JNull), #("BackgroundRectangleArrayOfArrays", jr.JNull), #("TitleAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("TitleProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("TitleLayerInfo", jr.JNull), #("TitleRectangleArrayOfArrays", jr.JNull), #("Instruction1AnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction1LayerInfo", jr.JNull), #("Instruction1RectangleArrayOfArrays", jr.JNull), #("Instruction2AnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction2LayerInfo", jr.JNull), #("Instruction2RectangleArrayOfArrays", jr.JNull), #("Instruction1bAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Instruction1bLayerInfo", jr.JNull), #("Instruction1bRectangleArrayOfArrays", jr.JNull), #("BackgroundGDGameLayerFactory", jr.JNull), #("TitleGDGameLayerFactory", jr.JNull), #("Instruction1GDGameLayerFactory", jr.JNull), #("Instruction2GDGameLayerFactory", jr.JNull), #("Instruction1bGDGameLayerFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit35)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD1SpecialAnimationGDResources$1

fn c2_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c2_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_TitleCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGDResources$1",
        "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$1",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_TitleCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c2_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD1SpecialAnimationGDResources$2

fn c3_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c3_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction1CustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGDResources$2",
        "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$2",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_Instruction1CustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c3_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD1SpecialAnimationGDResources$3

fn c4_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c4_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction2CustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGDResources$3",
        "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$3",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_Instruction2CustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c4_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD1SpecialAnimationGDResources$4

fn c5_jfields(this: jr.V) -> jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -> jr.V {
    jr.JNull
}

fn c5_m2__init(this: jr.V, jargs: List(jr.V)) -> jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction1bCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -> jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -> jr.Class {
    jr.Class(
        "GD1SpecialAnimationGDResources$4",
        "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$4",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_Instruction1bCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c5_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}


