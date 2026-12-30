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
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD0SpecialAnimationGDResources

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD0SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD0SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.new "GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" #[])
    JR.setField this "EnemyGDGameLayerFactoryList" (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader1GDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "Invader2GDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "Invader3GDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "ShipGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "BackgroundGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "BulletGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "LeftGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "RightGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "FireGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "ScoreTEXTGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "ScoreNUMGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "UFOGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "BombGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "CountGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "BombTextNUMGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "BaseGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD0SpecialAnimationGDResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD0SpecialAnimationGDResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD0SpecialAnimationGDResources" "instance" (&lt;- JR.new "GD0SpecialAnimationGDResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD0SpecialAnimationGDResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD0SpecialAnimationGDResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_scale : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getScaleThreed_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD0LayoutUtil" "getInstance_0" #[]) "scale")]))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "init_1" #[(JV.int 0)])
    let mut l_colorAsInt : JV := (JR.asI (JV.int 0))
    let mut l_basicColor : JV := JV.null
    let mut l_size : JV := (JR.asI (JV.int 0))
    let mut l_animationInterfaceFactoryInterfaceComposite1 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_ANIMATION_NAME")])
    JR.setField this "Invader1AnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite1 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite1 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Invader1ProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite1 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Invader1LayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_RECTANGLE_NAME")])
    JR.setField this "Invader1RectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER1_ANIMATION_NAME")])
    let mut l_Invader1BehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader1GDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGroupInterface"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader1GroupInterface")]), l_Invader1BehaviorList, (&lt;- JR.getField this "Invader1AnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader1ProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader1LayerInfo"), (&lt;- JR.getField this "Invader1RectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite2 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_ANIMATION_NAME")])
    JR.setField this "Invader2AnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite2 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite2 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Invader2ProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite2 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Invader2LayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_RECTANGLE_NAME")])
    JR.setField this "Invader2RectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER2_ANIMATION_NAME")])
    let mut l_Invader2BehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader2GDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGroupInterface"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader2GroupInterface")]), l_Invader2BehaviorList, (&lt;- JR.getField this "Invader2AnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader2ProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader2LayerInfo"), (&lt;- JR.getField this "Invader2RectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite3 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_ANIMATION_NAME")])
    JR.setField this "Invader3AnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite3 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite3 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Invader3ProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite3 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Invader3LayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_RECTANGLE_NAME")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    JR.setField this "Invader3RectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INVADER3_ANIMATION_NAME")])
    let mut l_Invader3BehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "Invader3GDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "EnemyGroupInterface"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Invader3GroupInterface")]), l_Invader3BehaviorList, (&lt;- JR.getField this "Invader3AnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader3ProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Invader3LayerInfo"), (&lt;- JR.getField this "Invader3RectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite4 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_ANIMATION_NAME")])
    JR.setField this "ShipAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite4 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite4 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "ShipProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite4 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "ShipLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_RECTANGLE_NAME")])
    JR.setField this "ShipRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SHIP_ANIMATION_NAME")])
    let mut l_ShipBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "ShipGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ShipGroupInterface")]), l_ShipBehaviorList, (&lt;- JR.getField this "ShipAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ShipProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ShipLayerInfo"), (&lt;- JR.getField this "ShipRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite5 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME")])
    JR.setField this "BackgroundAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite5 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite5 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite5 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BackgroundLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_RECTANGLE_NAME")])
    JR.setField this "BackgroundRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME")])
    let mut l_BackgroundBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGroupInterface")]), l_BackgroundBehaviorList, (&lt;- JR.getField this "BackgroundAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BackgroundLayerInfo"), (&lt;- JR.getField this "BackgroundRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite6 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_ANIMATION_NAME")])
    JR.setField this "BulletAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite6 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite6 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BulletProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite6 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BulletLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_RECTANGLE_NAME")])
    JR.setField this "BulletRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BULLET_ANIMATION_NAME")])
    let mut l_BulletBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BulletGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BulletGroupInterface")]), l_BulletBehaviorList, (&lt;- JR.getField this "BulletAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BulletProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BulletLayerInfo"), (&lt;- JR.getField this "BulletRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite7 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_ANIMATION_NAME")])
    JR.setField this "LeftAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite7 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite7 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "LeftProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite7 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "LeftLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_RECTANGLE_NAME")])
    JR.setField this "LeftRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "LEFT_ANIMATION_NAME")])
    let mut l_LeftBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "LeftGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "LeftGroupInterface")]), l_LeftBehaviorList, (&lt;- JR.getField this "LeftAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "LeftProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "LeftLayerInfo"), (&lt;- JR.getField this "LeftRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite8 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_ANIMATION_NAME")])
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    JR.setField this "RightAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite8 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite8 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "RightProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite8 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "RightLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_RECTANGLE_NAME")])
    JR.setField this "RightRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "RIGHT_ANIMATION_NAME")])
    let mut l_RightBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "RightGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "RightGroupInterface")]), l_RightBehaviorList, (&lt;- JR.getField this "RightAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "RightProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "RightLayerInfo"), (&lt;- JR.getField this "RightRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite9 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_ANIMATION_NAME")])
    JR.setField this "FireAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite9 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite9 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "FireProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite9 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "FireLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_RECTANGLE_NAME")])
    JR.setField this "FireRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "FIRE_ANIMATION_NAME")])
    let mut l_FireBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "FireGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "FireGroupInterface")]), l_FireBehaviorList, (&lt;- JR.getField this "FireAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "FireProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "FireLayerInfo"), (&lt;- JR.getField this "FireRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite10 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_ANIMATION_NAME")])
    JR.setField this "ScoreTEXTAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite10 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite10 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite10 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "ScoreTEXTLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_RECTANGLE_NAME")])
    JR.setField this "ScoreTEXTRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORETEXT_ANIMATION_NAME")])
    let mut l_ScoreTEXTBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_ScoreTEXTCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "ScoreTEXTAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_ScoreTEXTCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "ScoreTEXTLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_ScoreTEXTCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "ScoreTEXTLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_ScoreTEXTCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "ScoreTEXTGDGameLayerFactory" (&lt;- JR.newWith "GD0SpecialAnimationGDResources_jAnon1" this #[("jc_ScoreTEXTCustomTextAnimationFactory", l_ScoreTEXTCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreTEXTGroupInterface")]), l_ScoreTEXTBehaviorList, (&lt;- JR.getField this "ScoreTEXTAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ScoreTEXTLayerInfo"), (&lt;- JR.getField this "ScoreTEXTRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite11 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_ANIMATION_NAME")])
    JR.setField this "ScoreNUMAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite11 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite11 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite11 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "ScoreNUMLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_RECTANGLE_NAME")])
    JR.setField this "ScoreNUMRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "SCORENUM_ANIMATION_NAME")])
    let mut l_ScoreNUMBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_ScoreNUMCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "ScoreNUMAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_ScoreNUMCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "ScoreNUMLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_ScoreNUMCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "ScoreNUMLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_ScoreNUMCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "ScoreNUMGDGameLayerFactory" (&lt;- JR.newWith "GD0SpecialAnimationGDResources_jAnon2" this #[("jc_ScoreNUMCustomTextAnimationFactory", l_ScoreNUMCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "ScoreNUMGroupInterface")]), l_ScoreNUMBehaviorList, (&lt;- JR.getField this "ScoreNUMAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "ScoreNUMLayerInfo"), (&lt;- JR.getField this "ScoreNUMRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    let mut l_animationInterfaceFactoryInterfaceComposite12 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_ANIMATION_NAME")])
    JR.setField this "UFOAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite12 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite12 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "UFOProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite12 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "UFOLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_RECTANGLE_NAME")])
    JR.setField this "UFORectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "UFO_ANIMATION_NAME")])
    let mut l_UFOBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "UFOGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "UFOGroupInterface")]), l_UFOBehaviorList, (&lt;- JR.getField this "UFOAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "UFOProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "UFOLayerInfo"), (&lt;- JR.getField this "UFORectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite13 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_ANIMATION_NAME")])
    JR.setField this "BombAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite13 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite13 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BombProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite13 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BombLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_RECTANGLE_NAME")])
    JR.setField this "BombRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMB_ANIMATION_NAME")])
    let mut l_BombBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BombGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BombGroupInterface")]), l_BombBehaviorList, (&lt;- JR.getField this "BombAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BombProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BombLayerInfo"), (&lt;- JR.getField this "BombRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite14 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_ANIMATION_NAME")])
    JR.setField this "CountAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite14 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite14 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "CountProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite14 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "CountLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_RECTANGLE_NAME")])
    JR.setField this "CountRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "COUNT_ANIMATION_NAME")])
    let mut l_CountBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_CountCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "CountAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_CountCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "CountLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_CountCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "CountLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_CountCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "CountGDGameLayerFactory" (&lt;- JR.newWith "GD0SpecialAnimationGDResources_jAnon3" this #[("jc_CountCustomTextAnimationFactory", l_CountCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "CountGroupInterface")]), l_CountBehaviorList, (&lt;- JR.getField this "CountAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "CountProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "CountLayerInfo"), (&lt;- JR.getField this "CountRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite15 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_ANIMATION_NAME")])
    JR.setField this "BombTextNUMAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite15 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite15 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite15 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BombTextNUMLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_RECTANGLE_NAME")])
    JR.setField this "BombTextNUMRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BOMBTEXTNUM_ANIMATION_NAME")])
    let mut l_BombTextNUMBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 255), (JV.int 255), (JV.int 255)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_BombTextNUMCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "BombTextNUMAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_BombTextNUMCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "BombTextNUMLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_BombTextNUMCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "BombTextNUMLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_BombTextNUMCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "BombTextNUMGDGameLayerFactory" (&lt;- JR.newWith "GD0SpecialAnimationGDResources_jAnon4" this #[("jc_BombTextNUMCustomTextAnimationFactory", l_BombTextNUMCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BombTextNUMGroupInterface")]), l_BombTextNUMBehaviorList, (&lt;- JR.getField this "BombTextNUMAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BombTextNUMLayerInfo"), (&lt;- JR.getField this "BombTextNUMRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    let mut l_animationInterfaceFactoryInterfaceComposite16 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_ANIMATION_NAME")])
    JR.setField this "BaseAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite16 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite16 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BaseProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite16 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BaseLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_RECTANGLE_NAME")])
    JR.setField this "BaseRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BASE_ANIMATION_NAME")])
    let mut l_BaseBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BaseGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BaseGroupInterface")]), l_BaseBehaviorList, (&lt;- JR.getField this "BaseAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BaseProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BaseLayerInfo"), (&lt;- JR.getField this "BaseRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerFactoryList") "add_1" #[(&lt;- JR.getField this "Invader1GDGameLayerFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerFactoryList") "add_1" #[(&lt;- JR.getField this "Invader2GDGameLayerFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "EnemyGDGameLayerFactoryList") "add_1" #[(&lt;- JR.getField this "Invader3GDGameLayerFactory")])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGDResources",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGDResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("pointFactory", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("globals", JV.null), ("specialAnimationResources", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null), ("EnemyGDGameLayerFactoryList", JV.null), ("Invader1AnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader1ProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader1LayerInfo", JV.null), ("Invader1RectangleArrayOfArrays", JV.null), ("Invader2AnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader2ProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader2LayerInfo", JV.null), ("Invader2RectangleArrayOfArrays", JV.null), ("Invader3AnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader3ProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Invader3LayerInfo", JV.null), ("Invader3RectangleArrayOfArrays", JV.null), ("ShipAnimationInterfaceFactoryInterfaceArray", JV.null), ("ShipProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("ShipLayerInfo", JV.null), ("ShipRectangleArrayOfArrays", JV.null), ("BackgroundAnimationInterfaceFactoryInterfaceArray", JV.null), ("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BackgroundLayerInfo", JV.null), ("BackgroundRectangleArrayOfArrays", JV.null), ("BulletAnimationInterfaceFactoryInterfaceArray", JV.null), ("BulletProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BulletLayerInfo", JV.null), ("BulletRectangleArrayOfArrays", JV.null), ("LeftAnimationInterfaceFactoryInterfaceArray", JV.null), ("LeftProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("LeftLayerInfo", JV.null), ("LeftRectangleArrayOfArrays", JV.null), ("RightAnimationInterfaceFactoryInterfaceArray", JV.null), ("RightProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("RightLayerInfo", JV.null), ("RightRectangleArrayOfArrays", JV.null), ("FireAnimationInterfaceFactoryInterfaceArray", JV.null), ("FireProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("FireLayerInfo", JV.null), ("FireRectangleArrayOfArrays", JV.null), ("ScoreTEXTAnimationInterfaceFactoryInterfaceArray", JV.null), ("ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("ScoreTEXTLayerInfo", JV.null), ("ScoreTEXTRectangleArrayOfArrays", JV.null), ("ScoreNUMAnimationInterfaceFactoryInterfaceArray", JV.null), ("ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("ScoreNUMLayerInfo", JV.null), ("ScoreNUMRectangleArrayOfArrays", JV.null), ("UFOAnimationInterfaceFactoryInterfaceArray", JV.null), ("UFOProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("UFOLayerInfo", JV.null), ("UFORectangleArrayOfArrays", JV.null), ("BombAnimationInterfaceFactoryInterfaceArray", JV.null), ("BombProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BombLayerInfo", JV.null), ("BombRectangleArrayOfArrays", JV.null), ("CountAnimationInterfaceFactoryInterfaceArray", JV.null), ("CountProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("CountLayerInfo", JV.null), ("CountRectangleArrayOfArrays", JV.null), ("BombTextNUMAnimationInterfaceFactoryInterfaceArray", JV.null), ("BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BombTextNUMLayerInfo", JV.null), ("BombTextNUMRectangleArrayOfArrays", JV.null), ("BaseAnimationInterfaceFactoryInterfaceArray", JV.null), ("BaseProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BaseLayerInfo", JV.null), ("BaseRectangleArrayOfArrays", JV.null), ("Invader1GDGameLayerFactory", JV.null), ("Invader2GDGameLayerFactory", JV.null), ("Invader3GDGameLayerFactory", JV.null), ("ShipGDGameLayerFactory", JV.null), ("BackgroundGDGameLayerFactory", JV.null), ("BulletGDGameLayerFactory", JV.null), ("LeftGDGameLayerFactory", JV.null), ("RightGDGameLayerFactory", JV.null), ("FireGDGameLayerFactory", JV.null), ("ScoreTEXTGDGameLayerFactory", JV.null), ("ScoreNUMGDGameLayerFactory", JV.null), ("UFOGDGameLayerFactory", JV.null), ("BombGDGameLayerFactory", JV.null), ("CountGDGameLayerFactory", JV.null), ("BombTextNUMGDGameLayerFactory", JV.null), ("BaseGDGameLayerFactory", JV.null)],
    statics := #[("instance", JV.null)],
    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGDResources


namespace jclass_GD0SpecialAnimationGDResources_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon1" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_ScoreTEXTCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon1" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon1" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGDResources_jAnon1",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$1",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_ScoreTEXTCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGDResources_jAnon1


namespace jclass_GD0SpecialAnimationGDResources_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon2" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_ScoreNUMCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon2" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon2" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGDResources_jAnon2",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$2",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_ScoreNUMCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGDResources_jAnon2


namespace jclass_GD0SpecialAnimationGDResources_jAnon3

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon3" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_CountCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon3" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon3" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGDResources_jAnon3",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$3",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_CountCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGDResources_jAnon3


namespace jclass_GD0SpecialAnimationGDResources_jAnon4

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon4" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_BombTextNUMCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon4" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD0SpecialAnimationGDResources_jAnon4" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD0SpecialAnimationGDResources_jAnon4",
    javaName := "org.allbinary.game.canvas.GD0SpecialAnimationGDResources$4",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_BombTextNUMCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD0SpecialAnimationGDResources_jAnon4


</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>-- Generated Code Do Not Modify
-- package org.allbinary.game.canvas
import AllBinaryJava
set_option linter.unusedVariables false
set_option maxHeartbeats 0
set_option maxRecDepth 20000


namespace jclass_GD1SpecialAnimationGDResources

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    JR.setField this "basicColorUtil" (&lt;- JR.callStatic "BasicColorUtil" "getInstance_0" #[])
    JR.setField this "smallBasicColorCacheFactory" (&lt;- JR.callStatic "SmallBasicColorCacheFactory" "getInstance_0" #[])
    JR.setField this "globals" (&lt;- JR.callStatic "GD1SpecialAnimationGlobals" "getInstance_0" #[])
    JR.setField this "specialAnimationResources" (&lt;- JR.callStatic "GD1SpecialAnimationResources" "getInstance_0" #[])
    JR.setField this "animationInterfaceFactoryInterfaceFactory" (&lt;- JR.new "GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory" #[])
    JR.setField this "BackgroundGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "TitleGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "Instruction1GDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "Instruction2GDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    JR.setField this "Instruction1bGDGameLayerFactory" (&lt;- JR.getStatic "NullGDGameLayerFactory" "NULL_GD_GAME_LAYER_FACTORY")
    pure JV.null

def jclinit : JM JV := do
    JR.setStatic "GD1SpecialAnimationGDResources" "instance" (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")
    pure JV.null


def m_getInstanceOrCreate_0 (this : JV) (jargs : Array JV) : JM JV := do
    if JR.truth (&lt;- JR.eq (&lt;- JR.getStatic "GD1SpecialAnimationGDResources" "instance") (&lt;- JR.getField (&lt;- JR.callStatic "NullUtil" "getInstance_0" #[]) "NULL_OBJECT")) then
        JR.setStatic "GD1SpecialAnimationGDResources" "instance" (&lt;- JR.new "GD1SpecialAnimationGDResources" #[])
        pure ()
    return (&lt;- JR.getStatic "GD1SpecialAnimationGDResources" "instance")


def m_getInstance_0 (this : JV) (jargs : Array JV) : JM JV := do
    return (&lt;- JR.getStatic "GD1SpecialAnimationGDResources" "instance")


def jinit_0 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "SpecialAnimation" this #[(&lt;- JR.callStatic "AnimationBehavior" "getInstance_0" #[])]
    let _ &lt;- jfields this
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "commonStrings") "START"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "commonStrings") "CONSTRUCTOR")])
    let mut l_scale : JV := (JR.asF (&lt;- JR.call (&lt;- JR.callStatic "GDConfig" "getInstance_0" #[]) "getScaleThreed_1" #[(&lt;- JR.getField (&lt;- JR.callStatic "GD1LayoutUtil" "getInstance_0" #[]) "scale")]))
    let _ := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "init_1" #[(JV.int 1)])
    let mut l_colorAsInt : JV := (JR.asI (JV.int 0))
    let mut l_basicColor : JV := JV.null
    let mut l_size : JV := (JR.asI (JV.int 0))
    let mut l_animationInterfaceFactoryInterfaceComposite1 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME")])
    JR.setField this "BackgroundAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite1 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite1 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite1 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "BackgroundLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_RECTANGLE_NAME")])
    JR.setField this "BackgroundRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "BACKGROUND_ANIMATION_NAME")])
    let mut l_BackgroundBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    JR.setField this "BackgroundGDGameLayerFactory" (&lt;- JR.new "GDCustomGameLayerFactory" #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "BackgroundGroupInterface")]), l_BackgroundBehaviorList, (&lt;- JR.getField this "BackgroundAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BackgroundProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "BackgroundLayerInfo"), (&lt;- JR.getField this "BackgroundRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDRotationBehaviorFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite2 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_ANIMATION_NAME")])
    JR.setField this "TitleAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite2 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite2 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "TitleProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite2 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "TitleLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_RECTANGLE_NAME")])
    JR.setField this "TitleRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "TITLE_ANIMATION_NAME")])
    let mut l_TitleBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 178), (JV.int 0), (JV.int 0)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_TitleCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "TitleAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_TitleCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "TitleLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_TitleCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "TitleLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_TitleCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "TitleGDGameLayerFactory" (&lt;- JR.newWith "GD1SpecialAnimationGDResources_jAnon1" this #[("jc_TitleCustomTextAnimationFactory", l_TitleCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "TitleGroupInterface")]), l_TitleBehaviorList, (&lt;- JR.getField this "TitleAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "TitleProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "TitleLayerInfo"), (&lt;- JR.getField this "TitleRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite3 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_ANIMATION_NAME")])
    JR.setField this "Instruction1AnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite3 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite3 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite3 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Instruction1LayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_RECTANGLE_NAME")])
    JR.setField this "Instruction1RectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1_ANIMATION_NAME")])
    let mut l_Instruction1BehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 250), (JV.int 251), (JV.int 133)]))
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_Instruction1CustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "Instruction1AnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_Instruction1CustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction1LayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_Instruction1CustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction1LayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_Instruction1CustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "Instruction1GDGameLayerFactory" (&lt;- JR.newWith "GD1SpecialAnimationGDResources_jAnon2" this #[("jc_Instruction1CustomTextAnimationFactory", l_Instruction1CustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1GroupInterface")]), l_Instruction1BehaviorList, (&lt;- JR.getField this "Instruction1AnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction1LayerInfo"), (&lt;- JR.getField this "Instruction1RectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite4 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_ANIMATION_NAME")])
    JR.setField this "Instruction2AnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite4 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite4 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite4 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Instruction2LayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_RECTANGLE_NAME")])
    JR.setField this "Instruction2RectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION2_ANIMATION_NAME")])
    let mut l_Instruction2BehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 145), (JV.int 218), (JV.int 76)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_Instruction2CustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "Instruction2AnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_Instruction2CustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction2LayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_Instruction2CustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction2LayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_Instruction2CustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "Instruction2GDGameLayerFactory" (&lt;- JR.newWith "GD1SpecialAnimationGDResources_jAnon3" this #[("jc_Instruction2CustomTextAnimationFactory", l_Instruction2CustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction2GroupInterface")]), l_Instruction2BehaviorList, (&lt;- JR.getField this "Instruction2AnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction2LayerInfo"), (&lt;- JR.getField this "Instruction2RectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let mut l_animationInterfaceFactoryInterfaceComposite5 : JV := (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_ANIMATION_NAME")])
    JR.setField this "Instruction1bAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_animationInterfaceFactoryInterfaceComposite5 "getAnimationInterfaceFactoryInterfaceArray_0" #[])
    let mut l_baseAnimationInterfaceFactoryInterfaceComposite5 : JV := ((&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getBasicAnimationInterfaceFactoryInstance_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME")]))
    JR.setField this "Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray" (&lt;- JR.call l_baseAnimationInterfaceFactoryInterfaceComposite5 "getBasicAnimationInterfaceFactoryInterfaceArray_0" #[])
    JR.setField this "Instruction1bLayerInfo" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangle_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_RECTANGLE_NAME")])
    JR.setField this "Instruction1bRectangleArrayOfArrays" (&lt;- JR.call (&lt;- JR.getField this "animationInterfaceFactoryInterfaceFactory") "getRectangleArrayOfArrays_1" #[(&lt;- JR.getField (&lt;- JR.getField this "specialAnimationResources") "INSTRUCTION1B_ANIMATION_NAME")])
    let mut l_Instruction1bBehaviorList : JV := (&lt;- JR.new "BasicArrayListD" #[])
    l_colorAsInt := (JR.asI (&lt;- JR.call (&lt;- JR.getField this "basicColorUtil") "getARGB_4" #[(JV.int 255), (JV.int 250), (JV.int 251), (JV.int 133)]))
    l_basicColor := (&lt;- JR.call (&lt;- JR.getField this "smallBasicColorCacheFactory") "getAndOrCreate_1" #[l_colorAsInt])
    let mut l_Instruction1bCustomTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getField this "Instruction1bAnimationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_Instruction1bCustomTextAnimationFactory "basicColor" l_basicColor
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction1bLayerInfo") "setWidth_1" #[(JR.toI ((&lt;- JR.div (&lt;- JR.call l_Instruction1bCustomTextAnimationFactory "getWidth_0" #[]) l_scale)))])
    let _ := (&lt;- JR.call (&lt;- JR.getField this "Instruction1bLayerInfo") "setHeight_1" #[(JR.toI ((&lt;- JR.call l_Instruction1bCustomTextAnimationFactory "getHeight_0" #[])))])
    JR.setField this "Instruction1bGDGameLayerFactory" (&lt;- JR.newWith "GD1SpecialAnimationGDResources_jAnon4" this #[("jc_Instruction1bCustomTextAnimationFactory", l_Instruction1bCustomTextAnimationFactory), ("jc_scale", l_scale)] #[(&lt;- JR.callStatic "NullAnimationFactory" "getFactoryInstance_0" #[]), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerList"), (&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGDGameLayerDestroyedList"), (&lt;- JR.arrayOf "L" #[(&lt;- JR.getField (&lt;- JR.getField this "globals") "Instruction1bGroupInterface")]), l_Instruction1bBehaviorList, (&lt;- JR.getField this "Instruction1bAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray"), (&lt;- JR.getField this "Instruction1bLayerInfo"), (&lt;- JR.getField this "Instruction1bRectangleArrayOfArrays"), (&lt;- JR.callStatic "GDAnimationBehaviorBaseFactory" "getInstance_0" #[])])
    let _ := (&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "logUtil") "putF_3" #[(&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "commonStrings") "END"), this, (&lt;- JR.getField (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources" "commonStrings") "CONSTRUCTOR")])
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGDResources",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGDResources",
    super := "SpecialAnimation",
    interfaces := #[],
    isInterface := false,
    fields := #[("pointFactory", JV.null), ("basicColorUtil", JV.null), ("smallBasicColorCacheFactory", JV.null), ("globals", JV.null), ("specialAnimationResources", JV.null), ("animationInterfaceFactoryInterfaceFactory", JV.null), ("BackgroundAnimationInterfaceFactoryInterfaceArray", JV.null), ("BackgroundProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("BackgroundLayerInfo", JV.null), ("BackgroundRectangleArrayOfArrays", JV.null), ("TitleAnimationInterfaceFactoryInterfaceArray", JV.null), ("TitleProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("TitleLayerInfo", JV.null), ("TitleRectangleArrayOfArrays", JV.null), ("Instruction1AnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction1LayerInfo", JV.null), ("Instruction1RectangleArrayOfArrays", JV.null), ("Instruction2AnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction2LayerInfo", JV.null), ("Instruction2RectangleArrayOfArrays", JV.null), ("Instruction1bAnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray", JV.null), ("Instruction1bLayerInfo", JV.null), ("Instruction1bRectangleArrayOfArrays", JV.null), ("BackgroundGDGameLayerFactory", JV.null), ("TitleGDGameLayerFactory", JV.null), ("Instruction1GDGameLayerFactory", JV.null), ("Instruction2GDGameLayerFactory", JV.null), ("Instruction1bGDGameLayerFactory", JV.null)],
    statics := #[("instance", JV.null)],
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    methods := #[
        ("getInstanceOrCreate_0", #[], true, m_getInstanceOrCreate_0), 
        ("getInstance_0", #[], true, m_getInstance_0), 
        ("jinit_0", #[], false, jinit_0)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGDResources


namespace jclass_GD1SpecialAnimationGDResources_jAnon1

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon1" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_TitleCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon1" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon1" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGDResources_jAnon1",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$1",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_TitleCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGDResources_jAnon1


namespace jclass_GD1SpecialAnimationGDResources_jAnon2

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon2" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_Instruction1CustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon2" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon2" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGDResources_jAnon2",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$2",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_Instruction1CustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGDResources_jAnon2


namespace jclass_GD1SpecialAnimationGDResources_jAnon3

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon3" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_Instruction2CustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon3" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon3" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGDResources_jAnon3",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$3",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_Instruction2CustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGDResources_jAnon3


namespace jclass_GD1SpecialAnimationGDResources_jAnon4

def jfields (this : JV) : JM JV := do
    JR.setField this "pointFactory" (&lt;- JR.callStatic "PointFactory" "getInstance_0" #[])
    pure JV.null

def jclinit : JM JV := do
    pure JV.null


def m_init_3 (this : JV) (jargs : Array JV) : JM JV := do
    let mut l_gdObject : JV := (JR.arg jargs 0)
    let mut l_scaleX : JV := (JR.asF (JR.arg jargs 1))
    let mut l_scaleY : JV := (JR.asF (JR.arg jargs 2))
    let mut l_customTextAnimationFactory : JV := (&lt;- JR.aget (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon4" "animationInterfaceFactoryInterfaceArray") (JV.int 0))
    JR.setField l_gdObject "width" (JR.asI (JR.toI ((&lt;- JR.div (&lt;- JR.call (&lt;- JR.getField this "jc_Instruction1bCustomTextAnimationFactory") "getWidth_0" #[]) (&lt;- JR.getField this "jc_scale")))))
    JR.setField l_gdObject "height" (JR.asI (JR.toI ((&lt;- JR.call l_customTextAnimationFactory "getHeight_0" #[]))))
    let mut l_rectangle : JV := (&lt;- JR.new "J_org_allbinary_graphics_Rectangle" #[(&lt;- JR.getField (&lt;- JR.getField this "pointFactory") "ZERO_ZERO"), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon4" "layerInfo") "getWidth_0" #[]))), (JR.toI ((&lt;- JR.call (&lt;- JR.getInherited this "GD1SpecialAnimationGDResources_jAnon4" "layerInfo") "getHeight_0" #[])))])
    return l_rectangle


def jinit_10 (this : JV) (jargs : Array JV) : JM JV := do
    let _ &lt;- JR.superInit "GDCustomGameLayerFactory" this jargs
    let _ &lt;- jfields this
    pure this

initialize JR.registerClass {
    name := "GD1SpecialAnimationGDResources_jAnon4",
    javaName := "org.allbinary.game.canvas.GD1SpecialAnimationGDResources$4",
    super := "GDCustomGameLayerFactory",
    interfaces := #[],
    isInterface := false,
    fields := #[("jouter", JV.null), ("jc_Instruction1bCustomTextAnimationFactory", JV.null), ("jc_scale", JV.null), ("pointFactory", JV.null)],
    statics := #[],
    methods := #[
        ("init_3", #["GDObject", "float", "float"], false, m_init_3), 
        ("jinit_10", #["Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object", "Object"], false, jinit_10)],
    fieldInit := jfields,
    clinit := jclinit }

end jclass_GD1SpecialAnimationGDResources_jAnon4


</xsl:text>
</xsl:template>
</xsl:stylesheet>
