<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GD0SpecialAnimationGDResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.set_field(this, "basicColorUtil", jr.call_static("BasicColorUtil", "getInstance_0", []))
    jr.set_field(this, "smallBasicColorCacheFactory", jr.call_static("SmallBasicColorCacheFactory", "getInstance_0", []))
    jr.set_field(this, "globals", jr.call_static("GD0SpecialAnimationGlobals", "getInstance_0", []))
    jr.set_field(this, "specialAnimationResources", jr.call_static("GD0SpecialAnimationResources", "getInstance_0", []))
    jr.set_field(this, "animationInterfaceFactoryInterfaceFactory", jr.new("GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory", []))
    jr.set_field(this, "EnemyGDGameLayerFactoryList", jr.new("BasicArrayListD", []))
    jr.set_field(this, "Invader1GDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "Invader2GDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "Invader3GDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "ShipGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "BackgroundGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "BulletGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "LeftGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "RightGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "FireGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "ScoreTEXTGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "ScoreNUMGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "UFOGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "BombGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "CountGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "BombTextNUMGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.set_field(this, "BaseGDGameLayerFactory", jr.get_static("NullGDGameLayerFactory", "NULL_GD_GAME_LAYER_FACTORY"))
    jr.JNull
}

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD0SpecialAnimationGDResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD0SpecialAnimationGDResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD0SpecialAnimationGDResources", "instance", jr.new("GD0SpecialAnimationGDResources", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD0SpecialAnimationGDResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD0SpecialAnimationGDResources", "instance")
}

fn c1_jinit91(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        jr.super_init("SpecialAnimation", this, [jr.call_static("AnimationBehavior", "getInstance_0", [])])
        c1_jfields(this)
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "commonStrings"), "START"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "commonStrings"), "CONSTRUCTOR")])
        let l_scale = jr.as_f(jr.call(jr.call_static("GDConfig", "getInstance_0", []), "getScaleThreed_1", [jr.get_field(jr.call_static("GD0LayoutUtil", "getInstance_0", []), "scale")]))
        jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "init_1", [jr.JInt(0)])
        let l_color_as_int = jr.cell(jr.as_i(jr.JInt(0)))
        let l_basic_color = jr.cell(jr.JNull)
        let l_size = jr.as_i(jr.JInt(0))
        let l_animation_interface_factory_interface_composite1 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_ANIMATION_NAME")])
        jr.set_field(this, "Invader1AnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite1, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite1 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Invader1ProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite1, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Invader1LayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_RECTANGLE_NAME")]))
        jr.set_field(this, "Invader1RectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER1_ANIMATION_NAME")]))
        let l__invader1_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "Invader1GDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Invader1GDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "EnemyGroupInterface"), jr.get_field(jr.get_field(this, "globals"), "Invader1GroupInterface")]), l__invader1_behavior_list, jr.get_field(this, "Invader1AnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader1ProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader1LayerInfo"), jr.get_field(this, "Invader1RectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite2 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_ANIMATION_NAME")])
        jr.set_field(this, "Invader2AnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite2, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite2 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Invader2ProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite2, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Invader2LayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_RECTANGLE_NAME")]))
        jr.set_field(this, "Invader2RectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER2_ANIMATION_NAME")]))
        let l__invader2_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "Invader2GDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Invader2GDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "EnemyGroupInterface"), jr.get_field(jr.get_field(this, "globals"), "Invader2GroupInterface")]), l__invader2_behavior_list, jr.get_field(this, "Invader2AnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader2ProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader2LayerInfo"), jr.get_field(this, "Invader2RectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite3 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_ANIMATION_NAME")])
        jr.set_field(this, "Invader3AnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite3, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite3 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "Invader3ProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite3, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "Invader3LayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_RECTANGLE_NAME")]))
        jr.set_field(this, "Invader3RectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "INVADER3_ANIMATION_NAME")]))
        let l__invader3_behavior_list = jr.new("BasicArrayListD", [])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jr.set_field(this, "Invader3GDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "Invader3GDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "EnemyGroupInterface"), jr.get_field(jr.get_field(this, "globals"), "Invader3GroupInterface")]), l__invader3_behavior_list, jr.get_field(this, "Invader3AnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader3ProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "Invader3LayerInfo"), jr.get_field(this, "Invader3RectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite4 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_ANIMATION_NAME")])
        jr.set_field(this, "ShipAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite4, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite4 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "ShipProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite4, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "ShipLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_RECTANGLE_NAME")]))
        jr.set_field(this, "ShipRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SHIP_ANIMATION_NAME")]))
        let l__ship_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "ShipGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "ShipGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "ShipGroupInterface")]), l__ship_behavior_list, jr.get_field(this, "ShipAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ShipProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ShipLayerInfo"), jr.get_field(this, "ShipRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite5 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME")])
        jr.set_field(this, "BackgroundAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite5, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite5 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite5, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BackgroundLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_RECTANGLE_NAME")]))
        jr.set_field(this, "BackgroundRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BACKGROUND_ANIMATION_NAME")]))
        let l__background_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "BackgroundGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BackgroundGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BackgroundGroupInterface")]), l__background_behavior_list, jr.get_field(this, "BackgroundAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BackgroundLayerInfo"), jr.get_field(this, "BackgroundRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite6 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_ANIMATION_NAME")])
        jr.set_field(this, "BulletAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite6, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite6 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BulletProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite6, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BulletLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_RECTANGLE_NAME")]))
        jr.set_field(this, "BulletRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BULLET_ANIMATION_NAME")]))
        let l__bullet_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "BulletGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BulletGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BulletGroupInterface")]), l__bullet_behavior_list, jr.get_field(this, "BulletAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BulletProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BulletLayerInfo"), jr.get_field(this, "BulletRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite7 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_ANIMATION_NAME")])
        jr.set_field(this, "LeftAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite7, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite7 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "LeftProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite7, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "LeftLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_RECTANGLE_NAME")]))
        jr.set_field(this, "LeftRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "LEFT_ANIMATION_NAME")]))
        let l__left_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "LeftGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "LeftGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "LeftGroupInterface")]), l__left_behavior_list, jr.get_field(this, "LeftAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "LeftProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "LeftLayerInfo"), jr.get_field(this, "LeftRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite8 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_ANIMATION_NAME")])
        jr.set_field(this, "RightAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite8, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite8 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "RightProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite8, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "RightLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_RECTANGLE_NAME")]))
        jr.set_field(this, "RightRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "RIGHT_ANIMATION_NAME")]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        let l__right_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "RightGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "RightGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "RightGroupInterface")]), l__right_behavior_list, jr.get_field(this, "RightAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "RightProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "RightLayerInfo"), jr.get_field(this, "RightRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite9 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_ANIMATION_NAME")])
        jr.set_field(this, "FireAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite9, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite9 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "FireProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite9, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "FireLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_RECTANGLE_NAME")]))
        jr.set_field(this, "FireRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "FIRE_ANIMATION_NAME")]))
        let l__fire_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "FireGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "FireGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "FireGroupInterface")]), l__fire_behavior_list, jr.get_field(this, "FireAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "FireProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "FireLayerInfo"), jr.get_field(this, "FireRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite10 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_ANIMATION_NAME")])
        jr.set_field(this, "ScoreTEXTAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite10, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite10 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite10, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "ScoreTEXTLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_RECTANGLE_NAME")]))
        jr.set_field(this, "ScoreTEXTRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORETEXT_ANIMATION_NAME")]))
        let l__score_t_e_x_t_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(255), jr.JInt(255), jr.JInt(255)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__score_t_e_x_t_custom_text_animation_factory = jr.aget(jr.get_field(this, "ScoreTEXTAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__score_t_e_x_t_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "ScoreTEXTLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__score_t_e_x_t_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "ScoreTEXTLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__score_t_e_x_t_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "ScoreTEXTGDGameLayerFactory", jr.new_with("GD0SpecialAnimationGDResources$1", this, [#("jc_ScoreTEXTCustomTextAnimationFactory", l__score_t_e_x_t_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "ScoreTEXTGroupInterface")]), l__score_t_e_x_t_behavior_list, jr.get_field(this, "ScoreTEXTAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ScoreTEXTLayerInfo"), jr.get_field(this, "ScoreTEXTRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite11 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_ANIMATION_NAME")])
        jr.set_field(this, "ScoreNUMAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite11, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite11 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite11, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "ScoreNUMLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_RECTANGLE_NAME")]))
        jr.set_field(this, "ScoreNUMRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "SCORENUM_ANIMATION_NAME")]))
        let l__score_n_u_m_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(255), jr.JInt(255), jr.JInt(255)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__score_n_u_m_custom_text_animation_factory = jr.aget(jr.get_field(this, "ScoreNUMAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__score_n_u_m_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "ScoreNUMLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__score_n_u_m_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "ScoreNUMLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__score_n_u_m_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "ScoreNUMGDGameLayerFactory", jr.new_with("GD0SpecialAnimationGDResources$2", this, [#("jc_ScoreNUMCustomTextAnimationFactory", l__score_n_u_m_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "ScoreNUMGroupInterface")]), l__score_n_u_m_behavior_list, jr.get_field(this, "ScoreNUMAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "ScoreNUMLayerInfo"), jr.get_field(this, "ScoreNUMRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite12 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_ANIMATION_NAME")])
        jr.set_field(this, "UFOAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite12, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite12 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "UFOProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite12, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "UFOLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_RECTANGLE_NAME")]))
        jr.set_field(this, "UFORectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "UFO_ANIMATION_NAME")]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        let l__u_f_o_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "UFOGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "UFOGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "UFOGroupInterface")]), l__u_f_o_behavior_list, jr.get_field(this, "UFOAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "UFOProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "UFOLayerInfo"), jr.get_field(this, "UFORectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite13 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_ANIMATION_NAME")])
        jr.set_field(this, "BombAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite13, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite13 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BombProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite13, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BombLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_RECTANGLE_NAME")]))
        jr.set_field(this, "BombRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMB_ANIMATION_NAME")]))
        let l__bomb_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "BombGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BombGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BombGroupInterface")]), l__bomb_behavior_list, jr.get_field(this, "BombAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BombProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BombLayerInfo"), jr.get_field(this, "BombRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite14 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_ANIMATION_NAME")])
        jr.set_field(this, "CountAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite14, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite14 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "CountProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite14, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "CountLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_RECTANGLE_NAME")]))
        jr.set_field(this, "CountRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "COUNT_ANIMATION_NAME")]))
        let l__count_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(255), jr.JInt(255), jr.JInt(255)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__count_custom_text_animation_factory = jr.aget(jr.get_field(this, "CountAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__count_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "CountLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__count_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "CountLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__count_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "CountGDGameLayerFactory", jr.new_with("GD0SpecialAnimationGDResources$3", this, [#("jc_CountCustomTextAnimationFactory", l__count_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "CountGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "CountGroupInterface")]), l__count_behavior_list, jr.get_field(this, "CountAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "CountProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "CountLayerInfo"), jr.get_field(this, "CountRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite15 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_ANIMATION_NAME")])
        jr.set_field(this, "BombTextNUMAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite15, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite15 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite15, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BombTextNUMLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_RECTANGLE_NAME")]))
        jr.set_field(this, "BombTextNUMRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BOMBTEXTNUM_ANIMATION_NAME")]))
        let l__bomb_text_n_u_m_behavior_list = jr.new("BasicArrayListD", [])
        jr.set(l_color_as_int, jr.as_i(jr.call(jr.get_field(this, "basicColorUtil"), "getARGB_4", [jr.JInt(255), jr.JInt(255), jr.JInt(255), jr.JInt(255)])))
        jr.set(l_basic_color, jr.call(jr.get_field(this, "smallBasicColorCacheFactory"), "getAndOrCreate_1", [jr.get(l_color_as_int)]))
        let l__bomb_text_n_u_m_custom_text_animation_factory = jr.aget(jr.get_field(this, "BombTextNUMAnimationInterfaceFactoryInterfaceArray"), jr.JInt(0))
        jr.set_field(l__bomb_text_n_u_m_custom_text_animation_factory, "basicColor", jr.get(l_basic_color))
        jr.call(jr.get_field(this, "BombTextNUMLayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__bomb_text_n_u_m_custom_text_animation_factory, "getWidth_0", []), l_scale))])
        jr.call(jr.get_field(this, "BombTextNUMLayerInfo"), "setHeight_1", [jr.to_i(jr.call(l__bomb_text_n_u_m_custom_text_animation_factory, "getHeight_0", []))])
        jr.set_field(this, "BombTextNUMGDGameLayerFactory", jr.new_with("GD0SpecialAnimationGDResources$4", this, [#("jc_BombTextNUMCustomTextAnimationFactory", l__bomb_text_n_u_m_custom_text_animation_factory), #("jc_scale", l_scale)], [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BombTextNUMGroupInterface")]), l__bomb_text_n_u_m_behavior_list, jr.get_field(this, "BombTextNUMAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BombTextNUMLayerInfo"), jr.get_field(this, "BombTextNUMRectangleArrayOfArrays"), jr.call_static("GDAnimationBehaviorBaseFactory", "getInstance_0", [])]))
        let l_animation_interface_factory_interface_composite16 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_ANIMATION_NAME")])
        jr.set_field(this, "BaseAnimationInterfaceFactoryInterfaceArray", jr.call(l_animation_interface_factory_interface_composite16, "getAnimationInterfaceFactoryInterfaceArray_0", []))
        let l_base_animation_interface_factory_interface_composite16 = jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getBasicAnimationInterfaceFactoryInstance_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_PROCEDURAL_ANIMATION_NAME")])
        jr.set_field(this, "BaseProceduralAnimationInterfaceFactoryInterfaceArray", jr.call(l_base_animation_interface_factory_interface_composite16, "getBasicAnimationInterfaceFactoryInterfaceArray_0", []))
        jr.set_field(this, "BaseLayerInfo", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangle_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_RECTANGLE_NAME")]))
        jr.set_field(this, "BaseRectangleArrayOfArrays", jr.call(jr.get_field(this, "animationInterfaceFactoryInterfaceFactory"), "getRectangleArrayOfArrays_1", [jr.get_field(jr.get_field(this, "specialAnimationResources"), "BASE_ANIMATION_NAME")]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        let l__base_behavior_list = jr.new("BasicArrayListD", [])
        jr.set_field(this, "BaseGDGameLayerFactory", jr.new("GDCustomGameLayerFactory", [jr.call_static("NullAnimationFactory", "getFactoryInstance_0", []), jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerList"), jr.get_field(jr.get_field(this, "globals"), "BaseGDGameLayerDestroyedList"), jr.array_of("L", [jr.get_field(jr.get_field(this, "globals"), "BaseGroupInterface")]), l__base_behavior_list, jr.get_field(this, "BaseAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BaseProceduralAnimationInterfaceFactoryInterfaceArray"), jr.get_field(this, "BaseLayerInfo"), jr.get_field(this, "BaseRectangleArrayOfArrays"), jr.call_static("GDRotationBehaviorFactory", "getInstance_0", [])]))
        jr.call(jr.get_field(this, "EnemyGDGameLayerFactoryList"), "add_1", [jr.get_field(this, "Invader1GDGameLayerFactory")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerFactoryList"), "add_1", [jr.get_field(this, "Invader2GDGameLayerFactory")])
        jr.call(jr.get_field(this, "EnemyGDGameLayerFactoryList"), "add_1", [jr.get_field(this, "Invader3GDGameLayerFactory")])
        jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "logUtil"), "putF_3", [jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "commonStrings"), "END"), this, jr.get_field(jr.get_inherited(this, "GD0SpecialAnimationGDResources", "commonStrings"), "CONSTRUCTOR")])
    this
}

fn c1_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGDResources",
        "org.allbinary.game.canvas.GD0SpecialAnimationGDResources",
        "SpecialAnimation",
        [],
        False,
        [#("pointFactory", jr.JNull), #("basicColorUtil", jr.JNull), #("smallBasicColorCacheFactory", jr.JNull), #("globals", jr.JNull), #("specialAnimationResources", jr.JNull), #("animationInterfaceFactoryInterfaceFactory", jr.JNull), #("EnemyGDGameLayerFactoryList", jr.JNull), #("Invader1AnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader1ProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader1LayerInfo", jr.JNull), #("Invader1RectangleArrayOfArrays", jr.JNull), #("Invader2AnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader2ProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader2LayerInfo", jr.JNull), #("Invader2RectangleArrayOfArrays", jr.JNull), #("Invader3AnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader3ProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("Invader3LayerInfo", jr.JNull), #("Invader3RectangleArrayOfArrays", jr.JNull), #("ShipAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ShipProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ShipLayerInfo", jr.JNull), #("ShipRectangleArrayOfArrays", jr.JNull), #("BackgroundAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BackgroundLayerInfo", jr.JNull), #("BackgroundRectangleArrayOfArrays", jr.JNull), #("BulletAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BulletProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BulletLayerInfo", jr.JNull), #("BulletRectangleArrayOfArrays", jr.JNull), #("LeftAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("LeftProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("LeftLayerInfo", jr.JNull), #("LeftRectangleArrayOfArrays", jr.JNull), #("RightAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("RightProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("RightLayerInfo", jr.JNull), #("RightRectangleArrayOfArrays", jr.JNull), #("FireAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("FireProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("FireLayerInfo", jr.JNull), #("FireRectangleArrayOfArrays", jr.JNull), #("ScoreTEXTAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ScoreTEXTLayerInfo", jr.JNull), #("ScoreTEXTRectangleArrayOfArrays", jr.JNull), #("ScoreNUMAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("ScoreNUMLayerInfo", jr.JNull), #("ScoreNUMRectangleArrayOfArrays", jr.JNull), #("UFOAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("UFOProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("UFOLayerInfo", jr.JNull), #("UFORectangleArrayOfArrays", jr.JNull), #("BombAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BombProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BombLayerInfo", jr.JNull), #("BombRectangleArrayOfArrays", jr.JNull), #("CountAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("CountProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("CountLayerInfo", jr.JNull), #("CountRectangleArrayOfArrays", jr.JNull), #("BombTextNUMAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BombTextNUMLayerInfo", jr.JNull), #("BombTextNUMRectangleArrayOfArrays", jr.JNull), #("BaseAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BaseProceduralAnimationInterfaceFactoryInterfaceArray", jr.JNull), #("BaseLayerInfo", jr.JNull), #("BaseRectangleArrayOfArrays", jr.JNull), #("Invader1GDGameLayerFactory", jr.JNull), #("Invader2GDGameLayerFactory", jr.JNull), #("Invader3GDGameLayerFactory", jr.JNull), #("ShipGDGameLayerFactory", jr.JNull), #("BackgroundGDGameLayerFactory", jr.JNull), #("BulletGDGameLayerFactory", jr.JNull), #("LeftGDGameLayerFactory", jr.JNull), #("RightGDGameLayerFactory", jr.JNull), #("FireGDGameLayerFactory", jr.JNull), #("ScoreTEXTGDGameLayerFactory", jr.JNull), #("ScoreNUMGDGameLayerFactory", jr.JNull), #("UFOGDGameLayerFactory", jr.JNull), #("BombGDGameLayerFactory", jr.JNull), #("CountGDGameLayerFactory", jr.JNull), #("BombTextNUMGDGameLayerFactory", jr.JNull), #("BaseGDGameLayerFactory", jr.JNull)],
        [#("instance", jr.JNull)],
        [
            jr.Method("getInstanceOrCreate_0", [], True, c1_m2__getinstanceorcreate), 
            jr.Method("getInstance_0", [], True, c1_m3__getinstance), 
            jr.Method("jinit_0", [], False, c1_jinit91)],
        c1_jfields,
        c1_jclinit,
    )
}

// class GD0SpecialAnimationGDResources$1

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD0SpecialAnimationGDResources$1", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_ScoreTEXTCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$1", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$1", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGDResources$1",
        "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$1",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_ScoreTEXTCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c2_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c2_jinit)],
        c2_jfields,
        c2_jclinit,
    )
}

// class GD0SpecialAnimationGDResources$2

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD0SpecialAnimationGDResources$2", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_ScoreNUMCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$2", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$2", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGDResources$2",
        "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$2",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_ScoreNUMCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c3_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c3_jinit)],
        c3_jfields,
        c3_jclinit,
    )
}

// class GD0SpecialAnimationGDResources$3

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD0SpecialAnimationGDResources$3", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_CountCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$3", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$3", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGDResources$3",
        "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$3",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_CountCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c4_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c4_jinit)],
        c4_jfields,
        c4_jclinit,
    )
}

// class GD0SpecialAnimationGDResources$4

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD0SpecialAnimationGDResources$4", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_BombTextNUMCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$4", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD0SpecialAnimationGDResources$4", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
    jr.Class(
        "GD0SpecialAnimationGDResources$4",
        "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$4",
        "GDCustomGameLayerFactory",
        [],
        False,
        [#("jouter", jr.JNull), #("jc_BombTextNUMCustomTextAnimationFactory", jr.JNull), #("jc_scale", jr.JNull), #("pointFactory", jr.JNull)],
        [],
        [
            jr.Method("init_3", ["GDObject", "float", "float"], False, c5_m2__init), 
            jr.Method("jinit_10", ["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], False, c5_jinit)],
        c5_jfields,
        c5_jclinit,
    )
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
import jr

pub fn jclasses() -&gt; List(jr.Class) {
    [c1_class(), c2_class(), c3_class(), c4_class(), c5_class()]
}

// class GD1SpecialAnimationGDResources

fn c1_jfields(this: jr.V) -&gt; jr.V {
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

fn c1_jclinit(this: jr.V) -&gt; jr.V {
    jr.set_static("GD1SpecialAnimationGDResources", "instance", jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))
    jr.JNull
}

fn c1_m2__getinstanceorcreate(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
        case jr.truth(jr.eq(jr.get_static("GD1SpecialAnimationGDResources", "instance"), jr.get_field(jr.call_static("NullUtil", "getInstance_0", []), "NULL_OBJECT"))) {
            True -&gt; {
            jr.set_static("GD1SpecialAnimationGDResources", "instance", jr.new("GD1SpecialAnimationGDResources", []))
            Nil
        }
            False -&gt; Nil
        }
    jr.get_static("GD1SpecialAnimationGDResources", "instance")
}

fn c1_m3__getinstance(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.get_static("GD1SpecialAnimationGDResources", "instance")
}

fn c1_jinit35(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        jr.call(jr.get_field(this, "Instruction1LayerInfo"), "setWidth_1", [jr.to_i(jr.div(jr.call(l__instruction1_custom_text_animation_factory, "getWidth_0", []), l_scale))])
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

fn c1_class() -&gt; jr.Class {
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

fn c2_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c2_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c2_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_TitleCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$1", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c2_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c2_jfields(this)
    this
}

fn c2_class() -&gt; jr.Class {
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

fn c3_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c3_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c3_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction1CustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$2", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c3_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c3_jfields(this)
    this
}

fn c3_class() -&gt; jr.Class {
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

fn c4_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c4_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c4_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction2CustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$3", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c4_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c4_jfields(this)
    this
}

fn c4_class() -&gt; jr.Class {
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

fn c5_jfields(this: jr.V) -&gt; jr.V {
    jr.set_field(this, "pointFactory", jr.call_static("PointFactory", "getInstance_0", []))
    jr.JNull
}

fn c5_jclinit(this: jr.V) -&gt; jr.V {
    jr.JNull
}

fn c5_m2__init(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    let assert [l_gd_object, l_scale_x, l_scale_y] = jargs
    let l_scale_x = jr.as_f(l_scale_x)
    let l_scale_y = jr.as_f(l_scale_y)
                let l_custom_text_animation_factory = jr.aget(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "animationInterfaceFactoryInterfaceArray"), jr.JInt(0))
                jr.set_field(l_gd_object, "width", jr.as_i(jr.to_i(jr.div(jr.call(jr.get_field(this, "jc_Instruction1bCustomTextAnimationFactory"), "getWidth_0", []), jr.get_field(this, "jc_scale")))))
                jr.set_field(l_gd_object, "height", jr.as_i(jr.to_i(jr.call(l_custom_text_animation_factory, "getHeight_0", []))))
                let l_rectangle = jr.new("GameRectangle", [jr.get_field(jr.get_field(this, "pointFactory"), "ZERO_ZERO"), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "layerInfo"), "getWidth_0", [])), jr.to_i(jr.call(jr.get_inherited(this, "GD1SpecialAnimationGDResources$4", "layerInfo"), "getHeight_0", []))])
    l_rectangle
}

fn c5_jinit(this: jr.V, jargs: List(jr.V)) -&gt; jr.V {
    jr.super_init("GDCustomGameLayerFactory", this, jargs)
    c5_jfields(this)
    this
}

fn c5_class() -&gt; jr.Class {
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
