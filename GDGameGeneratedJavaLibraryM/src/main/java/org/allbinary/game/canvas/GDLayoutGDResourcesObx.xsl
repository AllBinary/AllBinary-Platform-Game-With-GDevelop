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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationGDResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationGDResources* = POINTER TO RECORD (SpecialAnimation)
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_globals*: Object
    f_specialAnimationResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
    f_EnemyGDGameLayerFactoryList*: Object
    f_Invader1AnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader1LayerInfo*: Object
    f_Invader1RectangleArrayOfArrays*: JObjArray
    f_Invader2AnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader2LayerInfo*: Object
    f_Invader2RectangleArrayOfArrays*: JObjArray
    f_Invader3AnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Invader3LayerInfo*: Object
    f_Invader3RectangleArrayOfArrays*: JObjArray
    f_ShipAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ShipProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ShipLayerInfo*: Object
    f_ShipRectangleArrayOfArrays*: JObjArray
    f_BackgroundAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BackgroundLayerInfo*: Object
    f_BackgroundRectangleArrayOfArrays*: JObjArray
    f_BulletAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BulletProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BulletLayerInfo*: Object
    f_BulletRectangleArrayOfArrays*: JObjArray
    f_LeftAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_LeftProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_LeftLayerInfo*: Object
    f_LeftRectangleArrayOfArrays*: JObjArray
    f_RightAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_RightProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_RightLayerInfo*: Object
    f_RightRectangleArrayOfArrays*: JObjArray
    f_FireAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_FireProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_FireLayerInfo*: Object
    f_FireRectangleArrayOfArrays*: JObjArray
    f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ScoreTEXTLayerInfo*: Object
    f_ScoreTEXTRectangleArrayOfArrays*: JObjArray
    f_ScoreNUMAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_ScoreNUMLayerInfo*: Object
    f_ScoreNUMRectangleArrayOfArrays*: JObjArray
    f_UFOAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_UFOProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_UFOLayerInfo*: Object
    f_UFORectangleArrayOfArrays*: JObjArray
    f_BombAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BombProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BombLayerInfo*: Object
    f_BombRectangleArrayOfArrays*: JObjArray
    f_CountAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_CountProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_CountLayerInfo*: Object
    f_CountRectangleArrayOfArrays*: JObjArray
    f_BombTextNUMAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BombTextNUMLayerInfo*: Object
    f_BombTextNUMRectangleArrayOfArrays*: JObjArray
    f_BaseAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BaseProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BaseLayerInfo*: Object
    f_BaseRectangleArrayOfArrays*: JObjArray
    f_Invader1GDGameLayerFactory*: Object
    f_Invader2GDGameLayerFactory*: Object
    f_Invader3GDGameLayerFactory*: Object
    f_ShipGDGameLayerFactory*: Object
    f_BackgroundGDGameLayerFactory*: Object
    f_BulletGDGameLayerFactory*: Object
    f_LeftGDGameLayerFactory*: Object
    f_RightGDGameLayerFactory*: Object
    f_FireGDGameLayerFactory*: Object
    f_ScoreTEXTGDGameLayerFactory*: Object
    f_ScoreNUMGDGameLayerFactory*: Object
    f_UFOGDGameLayerFactory*: Object
    f_BombGDGameLayerFactory*: Object
    f_CountGDGameLayerFactory*: Object
    f_BombTextNUMGDGameLayerFactory*: Object
    f_BaseGDGameLayerFactory*: Object
  END
VAR
  GD0SpecialAnimationGDResources__sinit: BOOLEAN
  GD0SpecialAnimationGDResources__sv_instance*: Object
PROCEDURE GD0SpecialAnimationGDResources__sget_instance*(): Object; BEGIN GD0SpecialAnimationGDResources__clinit(); RETURN GD0SpecialAnimationGDResources__sv_instance END GD0SpecialAnimationGDResources__sget_instance;
PROCEDURE GD0SpecialAnimationGDResources__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationGDResources__clinit(); GD0SpecialAnimationGDResources__sv_instance := v; RETURN v END GD0SpecialAnimationGDResources__sset_instance;
PROCEDURE GD0SpecialAnimationGDResources__clinit*();
BEGIN
    IF GD0SpecialAnimationGDResources__sinit THEN RETURN END
    GD0SpecialAnimationGDResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationGDResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationGDResources__clinit;
PROCEDURE GD0SpecialAnimationGDResources__initFields*(this: GD0SpecialAnimationGDResources);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_specialAnimationResources := GD0SpecialAnimationResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__h()
    this.f_EnemyGDGameLayerFactoryList := BasicArrayListD__new_0__h()
    this.f_Invader1GDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_Invader2GDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_Invader3GDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_ShipGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_BackgroundGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_BulletGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_LeftGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_RightGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_FireGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_ScoreTEXTGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_ScoreNUMGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_UFOGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_BombGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_CountGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_BombTextNUMGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_BaseGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
END GD0SpecialAnimationGDResources__initFields;
PROCEDURE GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD0SpecialAnimationGDResources__clinit()
        IF (GD0SpecialAnimationGDResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationGDResources__sget_instance() := GD0SpecialAnimationGDResources__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationGDResources(GD0SpecialAnimationGDResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD0SpecialAnimationGDResources__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationGDResources__clinit()
        RETURN jcast_GD0SpecialAnimationGDResources(GD0SpecialAnimationGDResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationGDResources__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationGDResources__init_0__p*(this: GD0SpecialAnimationGDResources);
  VAR
    l_scale: REAL
    l_colorAsInt: INT32
    l_basicColor: Object
    l_size: INT32
    l_animationInterfaceFactoryInterfaceComposite1: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite1: Object
    l_Invader1BehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite2: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite2: Object
    l_Invader2BehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite3: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite3: Object
    l_Invader3BehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite4: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite4: Object
    l_ShipBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite5: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite5: Object
    l_BackgroundBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite6: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite6: Object
    l_BulletBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite7: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite7: Object
    l_LeftBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite8: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite8: Object
    l_RightBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite9: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite9: Object
    l_FireBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite10: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite10: Object
    l_ScoreTEXTBehaviorList: Object
    l_ScoreTEXTCustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite11: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite11: Object
    l_ScoreNUMBehaviorList: Object
    l_ScoreNUMCustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite12: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite12: Object
    l_UFOBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite13: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite13: Object
    l_BombBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite14: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    l_baseAnimationInterfaceFactoryInterfaceComposite14: Object
    l_CountBehaviorList: Object
    l_CountCustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite15: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite15: Object
    l_BombTextNUMBehaviorList: Object
    l_BombTextNUMCustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite16: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite16: Object
    l_BaseBehaviorList: Object
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationGDResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_scale := jm_getScaleThreed_1__hF__cGDConfig(GDConfig__s_getInstance_0__h(), jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h()))
        jm_init_1__hI__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, 0)
        l_colorAsInt := 0
        
        l_size := 0
        l_animationInterfaceFactoryInterfaceComposite1 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER1_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Invader1AnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite1))
        l_baseAnimationInterfaceFactoryInterfaceComposite1 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER1_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite1))
        this.f_Invader1LayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER1_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Invader1RectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER1_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_Invader1BehaviorList := BasicArrayListD__new_0__h()
        this.f_Invader1GDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Invader1GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_Invader1GDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_putObj(jr_newObjArray(2), 0, jgetf_EnemyGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), 1, jgetf_Invader1GroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_Invader1BehaviorList, this.f_Invader1AnimationInterfaceFactoryInterfaceArray, this.f_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Invader1LayerInfo, this.f_Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite2 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER2_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Invader2AnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite2))
        l_baseAnimationInterfaceFactoryInterfaceComposite2 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER2_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite2))
        this.f_Invader2LayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER2_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Invader2RectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER2_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_Invader2BehaviorList := BasicArrayListD__new_0__h()
        this.f_Invader2GDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Invader2GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_Invader2GDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_putObj(jr_newObjArray(2), 0, jgetf_EnemyGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), 1, jgetf_Invader2GroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_Invader2BehaviorList, this.f_Invader2AnimationInterfaceFactoryInterfaceArray, this.f_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Invader2LayerInfo, this.f_Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite3 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER3_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Invader3AnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite3))
        l_baseAnimationInterfaceFactoryInterfaceComposite3 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER3_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite3))
        this.f_Invader3LayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER3_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Invader3RectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INVADER3_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_Invader3BehaviorList := BasicArrayListD__new_0__h()
        this.f_Invader3GDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Invader3GDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_Invader3GDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_putObj(jr_newObjArray(2), 0, jgetf_EnemyGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), 1, jgetf_Invader3GroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_Invader3BehaviorList, this.f_Invader3AnimationInterfaceFactoryInterfaceArray, this.f_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Invader3LayerInfo, this.f_Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite4 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SHIP_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_ShipAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite4))
        l_baseAnimationInterfaceFactoryInterfaceComposite4 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SHIP_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_ShipProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite4))
        this.f_ShipLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SHIP_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_ShipRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SHIP_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_ShipBehaviorList := BasicArrayListD__new_0__h()
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.f_ShipGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ShipGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_ShipGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_ShipBehaviorList, this.f_ShipAnimationInterfaceFactoryInterfaceArray, this.f_ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.f_ShipLayerInfo, this.f_ShipRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite5 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BackgroundAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite5))
        l_baseAnimationInterfaceFactoryInterfaceComposite5 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite5))
        this.f_BackgroundLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BackgroundRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_BackgroundBehaviorList := BasicArrayListD__new_0__h()
        this.f_BackgroundGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BackgroundGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BackgroundGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_BackgroundBehaviorList, this.f_BackgroundAnimationInterfaceFactoryInterfaceArray, this.f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BackgroundLayerInfo, this.f_BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite6 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BULLET_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BulletAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite6))
        l_baseAnimationInterfaceFactoryInterfaceComposite6 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BULLET_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BulletProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite6))
        this.f_BulletLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BULLET_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BulletRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BULLET_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_BulletBehaviorList := BasicArrayListD__new_0__h()
        this.f_BulletGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BulletGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BulletGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BulletGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_BulletBehaviorList, this.f_BulletAnimationInterfaceFactoryInterfaceArray, this.f_BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BulletLayerInfo, this.f_BulletRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite7 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_LEFT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_LeftAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite7))
        l_baseAnimationInterfaceFactoryInterfaceComposite7 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_LEFT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_LeftProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite7))
        this.f_LeftLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_LEFT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_LeftRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_LEFT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_LeftBehaviorList := BasicArrayListD__new_0__h()
        this.f_LeftGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_LeftGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_LeftGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_LeftBehaviorList, this.f_LeftAnimationInterfaceFactoryInterfaceArray, this.f_LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.f_LeftLayerInfo, this.f_LeftRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite8 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_RIGHT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_RightAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite8))
        l_baseAnimationInterfaceFactoryInterfaceComposite8 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_RIGHT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_RightProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite8))
        this.f_RightLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_RIGHT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_RightRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_RIGHT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_RightBehaviorList := BasicArrayListD__new_0__h()
        this.f_RightGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_RightGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_RightGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_RightBehaviorList, this.f_RightAnimationInterfaceFactoryInterfaceArray, this.f_RightProceduralAnimationInterfaceFactoryInterfaceArray, this.f_RightLayerInfo, this.f_RightRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite9 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_FIRE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        this.f_FireAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite9))
        l_baseAnimationInterfaceFactoryInterfaceComposite9 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_FIRE_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_FireProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite9))
        this.f_FireLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_FIRE_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_FireRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_FIRE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_FireBehaviorList := BasicArrayListD__new_0__h()
        this.f_FireGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_FireGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_FireGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_FireBehaviorList, this.f_FireAnimationInterfaceFactoryInterfaceArray, this.f_FireProceduralAnimationInterfaceFactoryInterfaceArray, this.f_FireLayerInfo, this.f_FireRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite10 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORETEXT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite10))
        l_baseAnimationInterfaceFactoryInterfaceComposite10 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORETEXT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite10))
        this.f_ScoreTEXTLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORETEXT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_ScoreTEXTRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORETEXT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_ScoreTEXTBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 255, 255, 255)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_ScoreTEXTCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_ScoreTEXTCustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_ScoreTEXTLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_ScoreTEXTCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_ScoreTEXTLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_ScoreTEXTCustomTextAnimationFactory)))
        this.f_ScoreTEXTGDGameLayerFactory := GD0SpecialAnimationGDResources_1__anew(this, l_ScoreTEXTCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ScoreTEXTGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_ScoreTEXTGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_ScoreTEXTBehaviorList, this.f_ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.f_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.f_ScoreTEXTLayerInfo, this.f_ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite11 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORENUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_ScoreNUMAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite11))
        l_baseAnimationInterfaceFactoryInterfaceComposite11 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORENUM_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite11))
        this.f_ScoreNUMLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORENUM_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_ScoreNUMRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_SCORENUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_ScoreNUMBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 255, 255, 255)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_ScoreNUMCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_ScoreNUMAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_ScoreNUMCustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_ScoreNUMLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_ScoreNUMCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_ScoreNUMLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_ScoreNUMCustomTextAnimationFactory)))
        this.f_ScoreNUMGDGameLayerFactory := GD0SpecialAnimationGDResources_2__anew(this, l_ScoreNUMCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_ScoreNUMGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_ScoreNUMGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_ScoreNUMBehaviorList, this.f_ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.f_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.f_ScoreNUMLayerInfo, this.f_ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite12 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_UFO_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_UFOAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite12))
        l_baseAnimationInterfaceFactoryInterfaceComposite12 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_UFO_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_UFOProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite12))
        this.f_UFOLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_UFO_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_UFORectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_UFO_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_UFOBehaviorList := BasicArrayListD__new_0__h()
        this.f_UFOGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_UFOGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_UFOGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_UFOGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_UFOBehaviorList, this.f_UFOAnimationInterfaceFactoryInterfaceArray, this.f_UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.f_UFOLayerInfo, this.f_UFORectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        l_animationInterfaceFactoryInterfaceComposite13 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMB_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BombAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite13))
        l_baseAnimationInterfaceFactoryInterfaceComposite13 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMB_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BombProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite13))
        this.f_BombLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMB_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BombRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMB_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_BombBehaviorList := BasicArrayListD__new_0__h()
        this.f_BombGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BombGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BombGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BombGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_BombBehaviorList, this.f_BombAnimationInterfaceFactoryInterfaceArray, this.f_BombProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BombLayerInfo, this.f_BombRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite14 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_COUNT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_CountAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite14))
        l_baseAnimationInterfaceFactoryInterfaceComposite14 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_COUNT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_CountProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite14))
        this.f_CountLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_COUNT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_CountRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_COUNT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_CountBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 255, 255, 255)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_CountCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_CountAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_CountCustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_CountLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_CountCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_CountLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_CountCustomTextAnimationFactory)))
        this.f_CountGDGameLayerFactory := GD0SpecialAnimationGDResources_3__anew(this, l_CountCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_CountGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_CountGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_CountBehaviorList, this.f_CountAnimationInterfaceFactoryInterfaceArray, this.f_CountProceduralAnimationInterfaceFactoryInterfaceArray, this.f_CountLayerInfo, this.f_CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite15 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMBTEXTNUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BombTextNUMAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite15))
        l_baseAnimationInterfaceFactoryInterfaceComposite15 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite15))
        this.f_BombTextNUMLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMBTEXTNUM_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BombTextNUMRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BOMBTEXTNUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        l_BombTextNUMBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 255, 255, 255)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_BombTextNUMCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_BombTextNUMAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_BombTextNUMCustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_BombTextNUMLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_BombTextNUMCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_BombTextNUMLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_BombTextNUMCustomTextAnimationFactory)))
        this.f_BombTextNUMGDGameLayerFactory := GD0SpecialAnimationGDResources_4__anew(this, l_BombTextNUMCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BombTextNUMGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BombTextNUMGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_BombTextNUMBehaviorList, this.f_BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.f_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BombTextNUMLayerInfo, this.f_BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite16 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BASE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BaseAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite16))
        l_baseAnimationInterfaceFactoryInterfaceComposite16 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BASE_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BaseProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite16))
        this.f_BaseLayerInfo := jm_getRectangle_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BASE_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BaseRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BASE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources))
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        l_BaseBehaviorList := BasicArrayListD__new_0__h()
        this.f_BaseGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BaseGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), jgetf_BaseGDGameLayerDestroyedList__cGD0SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BaseGroupInterface__cGD0SpecialAnimationGlobals(this.f_globals)), l_BaseBehaviorList, this.f_BaseAnimationInterfaceFactoryInterfaceArray, this.f_BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BaseLayerInfo, this.f_BaseRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerFactoryList, this.f_Invader1GDGameLayerFactory)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerFactoryList, this.f_Invader2GDGameLayerFactory)
        jm_add_1__hO__cBasicArrayList(this.f_EnemyGDGameLayerFactoryList, this.f_Invader3GDGameLayerFactory)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD0SpecialAnimationGDResources__init_0__p;
PROCEDURE GD0SpecialAnimationGDResources__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationGDResources
BEGIN
    GD0SpecialAnimationGDResources__clinit()
    NEW(this)
    GD0SpecialAnimationGDResources__init_0__p(this)
    RETURN this
END GD0SpecialAnimationGDResources__new_0__p;

(*jclass GD0SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_1 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources_1* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD0SpecialAnimationGDResources_1*: Object
    f_c_ScoreTEXTCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD0SpecialAnimationGDResources_1__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationGDResources_1__clinit*(); BEGIN END GD0SpecialAnimationGDResources_1__clinit;
PROCEDURE GD0SpecialAnimationGDResources_1__initFields*(this: GD0SpecialAnimationGDResources_1);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD0SpecialAnimationGDResources_1__initFields;
PROCEDURE GD0SpecialAnimationGDResources_1__anew*(l_jouter: Object; c_ScoreTEXTCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources_1
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationGDResources_1 := l_jouter
    this.f_c_ScoreTEXTCustomTextAnimationFactory := c_ScoreTEXTCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD0SpecialAnimationGDResources_1__initFields(this)
    RETURN this
END GD0SpecialAnimationGDResources_1__anew;
(*jparams GD0SpecialAnimationGDResources_1__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationGDResources_1) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_ScoreTEXTCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD0SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_2 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources_2* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD0SpecialAnimationGDResources_2*: Object
    f_c_ScoreNUMCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD0SpecialAnimationGDResources_2__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationGDResources_2__clinit*(); BEGIN END GD0SpecialAnimationGDResources_2__clinit;
PROCEDURE GD0SpecialAnimationGDResources_2__initFields*(this: GD0SpecialAnimationGDResources_2);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD0SpecialAnimationGDResources_2__initFields;
PROCEDURE GD0SpecialAnimationGDResources_2__anew*(l_jouter: Object; c_ScoreNUMCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources_2
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationGDResources_2 := l_jouter
    this.f_c_ScoreNUMCustomTextAnimationFactory := c_ScoreNUMCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD0SpecialAnimationGDResources_2__initFields(this)
    RETURN this
END GD0SpecialAnimationGDResources_2__anew;
(*jparams GD0SpecialAnimationGDResources_2__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationGDResources_2) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_ScoreNUMCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD0SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_3 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources_3* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD0SpecialAnimationGDResources_3*: Object
    f_c_CountCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD0SpecialAnimationGDResources_3__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationGDResources_3__clinit*(); BEGIN END GD0SpecialAnimationGDResources_3__clinit;
PROCEDURE GD0SpecialAnimationGDResources_3__initFields*(this: GD0SpecialAnimationGDResources_3);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD0SpecialAnimationGDResources_3__initFields;
PROCEDURE GD0SpecialAnimationGDResources_3__anew*(l_jouter: Object; c_CountCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources_3
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationGDResources_3 := l_jouter
    this.f_c_CountCustomTextAnimationFactory := c_CountCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD0SpecialAnimationGDResources_3__initFields(this)
    RETURN this
END GD0SpecialAnimationGDResources_3__anew;
(*jparams GD0SpecialAnimationGDResources_3__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationGDResources_3) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_CountCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD0SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory*)
(*jouter GD0SpecialAnimationGDResources_4 GD0SpecialAnimationGDResources inner*)
TYPE
  GD0SpecialAnimationGDResources_4* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD0SpecialAnimationGDResources_4*: Object
    f_c_BombTextNUMCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD0SpecialAnimationGDResources_4__sinit: BOOLEAN
PROCEDURE GD0SpecialAnimationGDResources_4__clinit*(); BEGIN END GD0SpecialAnimationGDResources_4__clinit;
PROCEDURE GD0SpecialAnimationGDResources_4__initFields*(this: GD0SpecialAnimationGDResources_4);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD0SpecialAnimationGDResources_4__initFields;
PROCEDURE GD0SpecialAnimationGDResources_4__anew*(l_jouter: Object; c_BombTextNUMCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD0SpecialAnimationGDResources_4
BEGIN
    NEW(this)
    this.f_jouter_GD0SpecialAnimationGDResources_4 := l_jouter
    this.f_c_BombTextNUMCustomTextAnimationFactory := c_BombTextNUMCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD0SpecialAnimationGDResources_4__initFields(this)
    RETURN this
END GD0SpecialAnimationGDResources_4__anew;
(*jparams GD0SpecialAnimationGDResources_4__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD0SpecialAnimationGDResources_4) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_BombTextNUMCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationGDResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationGDResources* = POINTER TO RECORD (SpecialAnimation)
    f_pointFactory*: Object
    f_basicColorUtil*: Object
    f_smallBasicColorCacheFactory*: Object
    f_globals*: Object
    f_specialAnimationResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
    f_BackgroundAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_BackgroundLayerInfo*: Object
    f_BackgroundRectangleArrayOfArrays*: JObjArray
    f_TitleAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_TitleProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_TitleLayerInfo*: Object
    f_TitleRectangleArrayOfArrays*: JObjArray
    f_Instruction1AnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction1LayerInfo*: Object
    f_Instruction1RectangleArrayOfArrays*: JObjArray
    f_Instruction2AnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction2LayerInfo*: Object
    f_Instruction2RectangleArrayOfArrays*: JObjArray
    f_Instruction1bAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray*: JObjArray
    f_Instruction1bLayerInfo*: Object
    f_Instruction1bRectangleArrayOfArrays*: JObjArray
    f_BackgroundGDGameLayerFactory*: Object
    f_TitleGDGameLayerFactory*: Object
    f_Instruction1GDGameLayerFactory*: Object
    f_Instruction2GDGameLayerFactory*: Object
    f_Instruction1bGDGameLayerFactory*: Object
  END
VAR
  GD1SpecialAnimationGDResources__sinit: BOOLEAN
  GD1SpecialAnimationGDResources__sv_instance*: Object
PROCEDURE GD1SpecialAnimationGDResources__sget_instance*(): Object; BEGIN GD1SpecialAnimationGDResources__clinit(); RETURN GD1SpecialAnimationGDResources__sv_instance END GD1SpecialAnimationGDResources__sget_instance;
PROCEDURE GD1SpecialAnimationGDResources__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationGDResources__clinit(); GD1SpecialAnimationGDResources__sv_instance := v; RETURN v END GD1SpecialAnimationGDResources__sset_instance;
PROCEDURE GD1SpecialAnimationGDResources__clinit*();
BEGIN
    IF GD1SpecialAnimationGDResources__sinit THEN RETURN END
    GD1SpecialAnimationGDResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationGDResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationGDResources__clinit;
PROCEDURE GD1SpecialAnimationGDResources__initFields*(this: GD1SpecialAnimationGDResources);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_specialAnimationResources := GD1SpecialAnimationResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__h()
    this.f_BackgroundGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_TitleGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_Instruction1GDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_Instruction2GDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
    this.f_Instruction1bGDGameLayerFactory := NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY()
END GD1SpecialAnimationGDResources__initFields;
PROCEDURE GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD1SpecialAnimationGDResources__clinit()
        IF (GD1SpecialAnimationGDResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationGDResources__sget_instance() := GD1SpecialAnimationGDResources__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationGDResources(GD1SpecialAnimationGDResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD1SpecialAnimationGDResources__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationGDResources__clinit()
        RETURN jcast_GD1SpecialAnimationGDResources(GD1SpecialAnimationGDResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationGDResources__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationGDResources__init_0__p*(this: GD1SpecialAnimationGDResources);
  VAR
    l_scale: REAL
    l_colorAsInt: INT32
    l_basicColor: Object
    l_size: INT32
    l_animationInterfaceFactoryInterfaceComposite1: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite1: Object
    l_BackgroundBehaviorList: Object
    l_animationInterfaceFactoryInterfaceComposite2: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite2: Object
    l_TitleBehaviorList: Object
    l_TitleCustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite3: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite3: Object
    l_Instruction1BehaviorList: Object
    l_Instruction1CustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite4: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite4: Object
    l_Instruction2BehaviorList: Object
    l_Instruction2CustomTextAnimationFactory: Object
    l_animationInterfaceFactoryInterfaceComposite5: Object
    l_baseAnimationInterfaceFactoryInterfaceComposite5: Object
    l_Instruction1bBehaviorList: Object
    l_Instruction1bCustomTextAnimationFactory: Object
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationGDResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_scale := jm_getScaleThreed_1__hF__cGDConfig(GDConfig__s_getInstance_0__h(), jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h()))
        jm_init_1__hI__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, 1)
        l_colorAsInt := 0
        
        l_size := 0
        l_animationInterfaceFactoryInterfaceComposite1 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_BackgroundAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite1))
        l_baseAnimationInterfaceFactoryInterfaceComposite1 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite1))
        this.f_BackgroundLayerInfo := jm_getRectangle_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_BackgroundRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_BACKGROUND_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        l_BackgroundBehaviorList := BasicArrayListD__new_0__h()
        this.f_BackgroundGDGameLayerFactory := GDCustomGameLayerFactory__new_10__hOOOAOOAOAOOAO2O(NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_BackgroundGDGameLayerDestroyedList__cGD1SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_BackgroundGroupInterface__cGD1SpecialAnimationGlobals(this.f_globals)), l_BackgroundBehaviorList, this.f_BackgroundAnimationInterfaceFactoryInterfaceArray, this.f_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.f_BackgroundLayerInfo, this.f_BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite2 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_TITLE_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_TitleAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite2))
        l_baseAnimationInterfaceFactoryInterfaceComposite2 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_TITLE_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_TitleProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite2))
        this.f_TitleLayerInfo := jm_getRectangle_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_TITLE_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_TitleRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_TITLE_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>        l_TitleBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 178, 0, 0)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_TitleCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_TitleAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_TitleCustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_TitleLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_TitleCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_TitleLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_TitleCustomTextAnimationFactory)))
        this.f_TitleGDGameLayerFactory := GD1SpecialAnimationGDResources_1__anew(this, l_TitleCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_TitleGDGameLayerDestroyedList__cGD1SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_TitleGroupInterface__cGD1SpecialAnimationGlobals(this.f_globals)), l_TitleBehaviorList, this.f_TitleAnimationInterfaceFactoryInterfaceArray, this.f_TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.f_TitleLayerInfo, this.f_TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite3 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Instruction1AnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite3))
        l_baseAnimationInterfaceFactoryInterfaceComposite3 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite3))
        this.f_Instruction1LayerInfo := jm_getRectangle_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Instruction1RectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        l_Instruction1BehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 250, 251, 133)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_Instruction1CustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_Instruction1AnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_Instruction1CustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_Instruction1LayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_Instruction1CustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_Instruction1LayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_Instruction1CustomTextAnimationFactory)))
        this.f_Instruction1GDGameLayerFactory := GD1SpecialAnimationGDResources_2__anew(this, l_Instruction1CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction1GDGameLayerDestroyedList__cGD1SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_Instruction1GroupInterface__cGD1SpecialAnimationGlobals(this.f_globals)), l_Instruction1BehaviorList, this.f_Instruction1AnimationInterfaceFactoryInterfaceArray, this.f_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Instruction1LayerInfo, this.f_Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite4 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION2_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Instruction2AnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite4))
        l_baseAnimationInterfaceFactoryInterfaceComposite4 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite4))
        this.f_Instruction2LayerInfo := jm_getRectangle_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION2_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Instruction2RectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION2_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        l_Instruction2BehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 145, 218, 76)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_Instruction2CustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_Instruction2AnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_Instruction2CustomTextAnimationFactory) := l_basicColor
        jm_setWidth_1__hI__cRectangle(this.f_Instruction2LayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_Instruction2CustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_Instruction2LayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_Instruction2CustomTextAnimationFactory)))
        this.f_Instruction2GDGameLayerFactory := GD1SpecialAnimationGDResources_3__anew(this, l_Instruction2CustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction2GDGameLayerDestroyedList__cGD1SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_Instruction2GroupInterface__cGD1SpecialAnimationGlobals(this.f_globals)), l_Instruction2BehaviorList, this.f_Instruction2AnimationInterfaceFactoryInterfaceArray, this.f_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Instruction2LayerInfo, this.f_Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        l_animationInterfaceFactoryInterfaceComposite5 := jcast_AnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1B_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        this.f_Instruction1bAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getAnimationInterfaceFactoryInterfaceArray_0__h__cAnimationInterfaceFactoryInterfaceComposite(l_animationInterfaceFactoryInterfaceComposite5))
        l_baseAnimationInterfaceFactoryInterfaceComposite5 := (jcast_BaseAnimationInterfaceFactoryInterfaceComposite(jm_getBasicAnimationInterfaceFactoryInstance_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))))
        this.f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray := jr_toObjArray(jm_getBasicAnimationInterfaceFactoryInterfaceArray_0__h__cBaseAnimationInterfaceFactoryInterfaceComposite(l_baseAnimationInterfaceFactoryInterfaceComposite5))
        this.f_Instruction1bLayerInfo := jm_getRectangle_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1B_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        this.f_Instruction1bRectangleArrayOfArrays := jm_getRectangleArrayOfArrays_1__hT__cGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, jgetf_INSTRUCTION1B_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources))
        l_Instruction1bBehaviorList := BasicArrayListD__new_0__h()
        l_colorAsInt := jm_getARGB_4__hIIII__cBasicColorUtil(this.f_basicColorUtil, 255, 250, 251, 133)
        l_basicColor := jm_getAndOrCreate_1__hI__cSmallBasicColorCacheFactory(this.f_smallBasicColorCacheFactory, l_colorAsInt)
        l_Instruction1bCustomTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_Instruction1bAnimationInterfaceFactoryInterfaceArray.a[0])
        jgetf_basicColor__cCustomTextAnimationFactory(l_Instruction1bCustomTextAnimationFactory) := l_basicColor
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        jm_setWidth_1__hI__cRectangle(this.f_Instruction1bLayerInfo, jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(l_Instruction1bCustomTextAnimationFactory)))) / l_scale))))
        jm_setHeight_1__hI__cRectangle(this.f_Instruction1bLayerInfo, (jm_getHeight_0__h__cCustomTextAnimationFactory(l_Instruction1bCustomTextAnimationFactory)))
        this.f_Instruction1bGDGameLayerFactory := GD1SpecialAnimationGDResources_4__anew(this, l_Instruction1bCustomTextAnimationFactory, l_scale, NullAnimationFactory__s_getFactoryInstance_0__h(), jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), jgetf_Instruction1bGDGameLayerDestroyedList__cGD1SpecialAnimationGlobals(this.f_globals), jr_putObj(jr_newObjArray(1), 0, jgetf_Instruction1bGroupInterface__cGD1SpecialAnimationGlobals(this.f_globals)), l_Instruction1bBehaviorList, this.f_Instruction1bAnimationInterfaceFactoryInterfaceArray, this.f_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.f_Instruction1bLayerInfo, this.f_Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory__s_getInstance_0__h())
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GD1SpecialAnimationGDResources__init_0__p;
PROCEDURE GD1SpecialAnimationGDResources__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationGDResources
BEGIN
    GD1SpecialAnimationGDResources__clinit()
    NEW(this)
    GD1SpecialAnimationGDResources__init_0__p(this)
    RETURN this
END GD1SpecialAnimationGDResources__new_0__p;

(*jclass GD1SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_1 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources_1* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD1SpecialAnimationGDResources_1*: Object
    f_c_TitleCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD1SpecialAnimationGDResources_1__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationGDResources_1__clinit*(); BEGIN END GD1SpecialAnimationGDResources_1__clinit;
PROCEDURE GD1SpecialAnimationGDResources_1__initFields*(this: GD1SpecialAnimationGDResources_1);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD1SpecialAnimationGDResources_1__initFields;
PROCEDURE GD1SpecialAnimationGDResources_1__anew*(l_jouter: Object; c_TitleCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources_1
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationGDResources_1 := l_jouter
    this.f_c_TitleCustomTextAnimationFactory := c_TitleCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD1SpecialAnimationGDResources_1__initFields(this)
    RETURN this
END GD1SpecialAnimationGDResources_1__anew;
(*jparams GD1SpecialAnimationGDResources_1__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationGDResources_1) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_TitleCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD1SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_2 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources_2* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD1SpecialAnimationGDResources_2*: Object
    f_c_Instruction1CustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD1SpecialAnimationGDResources_2__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationGDResources_2__clinit*(); BEGIN END GD1SpecialAnimationGDResources_2__clinit;
PROCEDURE GD1SpecialAnimationGDResources_2__initFields*(this: GD1SpecialAnimationGDResources_2);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD1SpecialAnimationGDResources_2__initFields;
PROCEDURE GD1SpecialAnimationGDResources_2__anew*(l_jouter: Object; c_Instruction1CustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources_2
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationGDResources_2 := l_jouter
    this.f_c_Instruction1CustomTextAnimationFactory := c_Instruction1CustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD1SpecialAnimationGDResources_2__initFields(this)
    RETURN this
END GD1SpecialAnimationGDResources_2__anew;
(*jparams GD1SpecialAnimationGDResources_2__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationGDResources_2) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_Instruction1CustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD1SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_3 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources_3* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD1SpecialAnimationGDResources_3*: Object
    f_c_Instruction2CustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD1SpecialAnimationGDResources_3__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationGDResources_3__clinit*(); BEGIN END GD1SpecialAnimationGDResources_3__clinit;
PROCEDURE GD1SpecialAnimationGDResources_3__initFields*(this: GD1SpecialAnimationGDResources_3);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD1SpecialAnimationGDResources_3__initFields;
PROCEDURE GD1SpecialAnimationGDResources_3__anew*(l_jouter: Object; c_Instruction2CustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources_3
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationGDResources_3 := l_jouter
    this.f_c_Instruction2CustomTextAnimationFactory := c_Instruction2CustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD1SpecialAnimationGDResources_3__initFields(this)
    RETURN this
END GD1SpecialAnimationGDResources_3__anew;
(*jparams GD1SpecialAnimationGDResources_3__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationGDResources_3) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_Instruction2CustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

(*jclass GD1SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory*)
(*jouter GD1SpecialAnimationGDResources_4 GD1SpecialAnimationGDResources inner*)
TYPE
  GD1SpecialAnimationGDResources_4* = POINTER TO RECORD (GDCustomGameLayerFactory)
    f_jouter_GD1SpecialAnimationGDResources_4*: Object
    f_c_Instruction1bCustomTextAnimationFactory*: Object
    f_c_scale*: REAL
    f_pointFactory*: Object
  END
VAR
  GD1SpecialAnimationGDResources_4__sinit: BOOLEAN
PROCEDURE GD1SpecialAnimationGDResources_4__clinit*(); BEGIN END GD1SpecialAnimationGDResources_4__clinit;
PROCEDURE GD1SpecialAnimationGDResources_4__initFields*(this: GD1SpecialAnimationGDResources_4);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
END GD1SpecialAnimationGDResources_4__initFields;
PROCEDURE GD1SpecialAnimationGDResources_4__anew*(l_jouter: Object; c_Instruction1bCustomTextAnimationFactory: Object; c_scale: REAL; a1: Object; a2: Object; a3: Object; a4: JObjArray; a5: Object; a6: JObjArray; a7: JObjArray; a8: Object; a9: JObjArray; a10: Object): Object;
  VAR this: GD1SpecialAnimationGDResources_4
BEGIN
    NEW(this)
    this.f_jouter_GD1SpecialAnimationGDResources_4 := l_jouter
    this.f_c_Instruction1bCustomTextAnimationFactory := c_Instruction1bCustomTextAnimationFactory
    this.f_c_scale := c_scale
    GDCustomGameLayerFactory__init_10__hOOOAOOAOAOOAO2O(this, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    GD1SpecialAnimationGDResources_4__initFields(this)
    RETURN this
END GD1SpecialAnimationGDResources_4__anew;
(*jparams GD1SpecialAnimationGDResources_4__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GD1SpecialAnimationGDResources_4) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_customTextAnimationFactory: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    l_rectangle: Object
BEGIN
                l_customTextAnimationFactory := jcast_CustomTextAnimationFactory(this.f_animationInterfaceFactoryInterfaceArray.a[0])
                jgetf_width__cGDObject(l_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cCustomTextAnimationFactory(this.f_c_Instruction1bCustomTextAnimationFactory)))) / this.f_c_scale)))
                jgetf_height__cGDObject(l_gdObject) := (jm_getHeight_0__h__cCustomTextAnimationFactory(l_customTextAnimationFactory))
                l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(this.f_pointFactory), (jm_getWidth_0__h(this.f_layerInfo)), (jm_getHeight_0__h(this.f_layerInfo)))
                RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
