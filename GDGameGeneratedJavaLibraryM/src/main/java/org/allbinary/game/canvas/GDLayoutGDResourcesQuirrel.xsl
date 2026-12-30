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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGDResources name=Phase1
::GD0SpecialAnimationGDResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD0SpecialAnimationGDResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD0SpecialAnimationGDResources"];
    pointFactory = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    globals = null;
    specialAnimationResources = null;
    animationInterfaceFactoryInterfaceFactory = null;
    EnemyGDGameLayerFactoryList = null;
    Invader1AnimationInterfaceFactoryInterfaceArray = null;
    Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Invader1LayerInfo = null;
    Invader1RectangleArrayOfArrays = null;
    Invader2AnimationInterfaceFactoryInterfaceArray = null;
    Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Invader2LayerInfo = null;
    Invader2RectangleArrayOfArrays = null;
    Invader3AnimationInterfaceFactoryInterfaceArray = null;
    Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Invader3LayerInfo = null;
    Invader3RectangleArrayOfArrays = null;
    ShipAnimationInterfaceFactoryInterfaceArray = null;
    ShipProceduralAnimationInterfaceFactoryInterfaceArray = null;
    ShipLayerInfo = null;
    ShipRectangleArrayOfArrays = null;
    BackgroundAnimationInterfaceFactoryInterfaceArray = null;
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BackgroundLayerInfo = null;
    BackgroundRectangleArrayOfArrays = null;
    BulletAnimationInterfaceFactoryInterfaceArray = null;
    BulletProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BulletLayerInfo = null;
    BulletRectangleArrayOfArrays = null;
    LeftAnimationInterfaceFactoryInterfaceArray = null;
    LeftProceduralAnimationInterfaceFactoryInterfaceArray = null;
    LeftLayerInfo = null;
    LeftRectangleArrayOfArrays = null;
    RightAnimationInterfaceFactoryInterfaceArray = null;
    RightProceduralAnimationInterfaceFactoryInterfaceArray = null;
    RightLayerInfo = null;
    RightRectangleArrayOfArrays = null;
    FireAnimationInterfaceFactoryInterfaceArray = null;
    FireProceduralAnimationInterfaceFactoryInterfaceArray = null;
    FireLayerInfo = null;
    FireRectangleArrayOfArrays = null;
    ScoreTEXTAnimationInterfaceFactoryInterfaceArray = null;
    ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = null;
    ScoreTEXTLayerInfo = null;
    ScoreTEXTRectangleArrayOfArrays = null;
    ScoreNUMAnimationInterfaceFactoryInterfaceArray = null;
    ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = null;
    ScoreNUMLayerInfo = null;
    ScoreNUMRectangleArrayOfArrays = null;
    UFOAnimationInterfaceFactoryInterfaceArray = null;
    UFOProceduralAnimationInterfaceFactoryInterfaceArray = null;
    UFOLayerInfo = null;
    UFORectangleArrayOfArrays = null;
    BombAnimationInterfaceFactoryInterfaceArray = null;
    BombProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BombLayerInfo = null;
    BombRectangleArrayOfArrays = null;
    CountAnimationInterfaceFactoryInterfaceArray = null;
    CountProceduralAnimationInterfaceFactoryInterfaceArray = null;
    CountLayerInfo = null;
    CountRectangleArrayOfArrays = null;
    BombTextNUMAnimationInterfaceFactoryInterfaceArray = null;
    BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BombTextNUMLayerInfo = null;
    BombTextNUMRectangleArrayOfArrays = null;
    BaseAnimationInterfaceFactoryInterfaceArray = null;
    BaseProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BaseLayerInfo = null;
    BaseRectangleArrayOfArrays = null;
    Invader1GDGameLayerFactory = null;
    Invader2GDGameLayerFactory = null;
    Invader3GDGameLayerFactory = null;
    ShipGDGameLayerFactory = null;
    BackgroundGDGameLayerFactory = null;
    BulletGDGameLayerFactory = null;
    LeftGDGameLayerFactory = null;
    RightGDGameLayerFactory = null;
    FireGDGameLayerFactory = null;
    ScoreTEXTGDGameLayerFactory = null;
    ScoreNUMGDGameLayerFactory = null;
    UFOGDGameLayerFactory = null;
    BombGDGameLayerFactory = null;
    CountGDGameLayerFactory = null;
    BombTextNUMGDGameLayerFactory = null;
    BaseGDGameLayerFactory = null;

    function initFields_GD0SpecialAnimationGDResources() {
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.globals = ::GD0SpecialAnimationGlobals.getInstance_0();
        this.specialAnimationResources = ::GD0SpecialAnimationResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
        this.EnemyGDGameLayerFactoryList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.Invader1GDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.Invader2GDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.Invader3GDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.ShipGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.BackgroundGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.BulletGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.LeftGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.RightGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.FireGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.ScoreTEXTGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.ScoreNUMGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.UFOGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.BombGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.CountGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.BombTextNUMGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.BaseGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
    }
    function staticGet_instance() {
        if (::GD0SpecialAnimationGDResources.jclinitstate[0] != 3) {
            ::jclinit(::GD0SpecialAnimationGDResources);
            if (!("GD0SpecialAnimationGDResources.instance" in ::jstatic)) {
                ::jstatic["GD0SpecialAnimationGDResources.instance"] &lt;- null;
                ::jstatic["GD0SpecialAnimationGDResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD0SpecialAnimationGDResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD0SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGDResources);
        ::jstatic["GD0SpecialAnimationGDResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD0SpecialAnimationGDResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD0SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGDResources);
        if ((::GD0SpecialAnimationGDResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD0SpecialAnimationGDResources.staticSet_instance(::GD0SpecialAnimationGDResources().jinit_GD0SpecialAnimationGDResources_0());
        }
        return ::GD0SpecialAnimationGDResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD0SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGDResources);
        return ::GD0SpecialAnimationGDResources.staticGet_instance();
    }
    

    function jinit_GD0SpecialAnimationGDResources_0() {
        if (::GD0SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD0SpecialAnimationGDResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD0SpecialAnimationGDResources();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local scale = ::GDConfig.getInstance_0().getScaleThreed_1(::GD0LayoutUtil.getInstance_0().scale);
        this.animationInterfaceFactoryInterfaceFactory.init_1(0);
        local colorAsInt = 0;
        local basicColor = null;
        local size = 0;
        local animationInterfaceFactoryInterfaceComposite1 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER1_ANIMATION_NAME);
        this.Invader1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite1 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER1_PROCEDURAL_ANIMATION_NAME));
        this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Invader1LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INVADER1_RECTANGLE_NAME);
        this.Invader1RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INVADER1_ANIMATION_NAME);
        local Invader1BehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader1GDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Invader1GDGameLayerList, this.globals.Invader1GDGameLayerDestroyedList, [this.globals.EnemyGroupInterface, this.globals.Invader1GroupInterface], Invader1BehaviorList, this.Invader1AnimationInterfaceFactoryInterfaceArray, this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader1LayerInfo, this.Invader1RectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        local animationInterfaceFactoryInterfaceComposite2 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER2_ANIMATION_NAME);
        this.Invader2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite2 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER2_PROCEDURAL_ANIMATION_NAME));
        this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Invader2LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INVADER2_RECTANGLE_NAME);
        this.Invader2RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INVADER2_ANIMATION_NAME);
        local Invader2BehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader2GDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Invader2GDGameLayerList, this.globals.Invader2GDGameLayerDestroyedList, [this.globals.EnemyGroupInterface, this.globals.Invader2GroupInterface], Invader2BehaviorList, this.Invader2AnimationInterfaceFactoryInterfaceArray, this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader2LayerInfo, this.Invader2RectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite3 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER3_ANIMATION_NAME);
        this.Invader3AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite3 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INVADER3_PROCEDURAL_ANIMATION_NAME));
        this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Invader3LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INVADER3_RECTANGLE_NAME);
        this.Invader3RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INVADER3_ANIMATION_NAME);
        local Invader3BehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.Invader3GDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Invader3GDGameLayerList, this.globals.Invader3GDGameLayerDestroyedList, [this.globals.EnemyGroupInterface, this.globals.Invader3GroupInterface], Invader3BehaviorList, this.Invader3AnimationInterfaceFactoryInterfaceArray, this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader3LayerInfo, this.Invader3RectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite4 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SHIP_ANIMATION_NAME);
        this.ShipAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite4 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SHIP_PROCEDURAL_ANIMATION_NAME));
        this.ShipProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.ShipLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.SHIP_RECTANGLE_NAME);
        this.ShipRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.SHIP_ANIMATION_NAME);
        local ShipBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.ShipGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.ShipGDGameLayerList, this.globals.ShipGDGameLayerDestroyedList, [this.globals.ShipGroupInterface], ShipBehaviorList, this.ShipAnimationInterfaceFactoryInterfaceArray, this.ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.ShipLayerInfo, this.ShipRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite5 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite5 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME));
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BackgroundLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME);
        this.BackgroundRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        local BackgroundBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BackgroundGDGameLayerList, this.globals.BackgroundGDGameLayerDestroyedList, [this.globals.BackgroundGroupInterface], BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite6 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BULLET_ANIMATION_NAME);
        this.BulletAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite6.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite6 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BULLET_PROCEDURAL_ANIMATION_NAME));
        this.BulletProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite6.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BulletLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BULLET_RECTANGLE_NAME);
        this.BulletRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BULLET_ANIMATION_NAME);
        local BulletBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BulletGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BulletGDGameLayerList, this.globals.BulletGDGameLayerDestroyedList, [this.globals.BulletGroupInterface], BulletBehaviorList, this.BulletAnimationInterfaceFactoryInterfaceArray, this.BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.BulletLayerInfo, this.BulletRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite7 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.LEFT_ANIMATION_NAME);
        this.LeftAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite7.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite7 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.LEFT_PROCEDURAL_ANIMATION_NAME));
        this.LeftProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite7.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.LeftLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.LEFT_RECTANGLE_NAME);
        this.LeftRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.LEFT_ANIMATION_NAME);
        local LeftBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.LeftGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.LeftGDGameLayerList, this.globals.LeftGDGameLayerDestroyedList, [this.globals.LeftGroupInterface], LeftBehaviorList, this.LeftAnimationInterfaceFactoryInterfaceArray, this.LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.LeftLayerInfo, this.LeftRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite8 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.RIGHT_ANIMATION_NAME);
        this.RightAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite8.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite8 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.RIGHT_PROCEDURAL_ANIMATION_NAME));
        this.RightProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite8.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.RightLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.RIGHT_RECTANGLE_NAME);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        this.RightRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.RIGHT_ANIMATION_NAME);
        local RightBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.RightGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.RightGDGameLayerList, this.globals.RightGDGameLayerDestroyedList, [this.globals.RightGroupInterface], RightBehaviorList, this.RightAnimationInterfaceFactoryInterfaceArray, this.RightProceduralAnimationInterfaceFactoryInterfaceArray, this.RightLayerInfo, this.RightRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite9 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.FIRE_ANIMATION_NAME);
        this.FireAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite9.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite9 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.FIRE_PROCEDURAL_ANIMATION_NAME));
        this.FireProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite9.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.FireLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.FIRE_RECTANGLE_NAME);
        this.FireRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.FIRE_ANIMATION_NAME);
        local FireBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.FireGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.FireGDGameLayerList, this.globals.FireGDGameLayerDestroyedList, [this.globals.FireGroupInterface], FireBehaviorList, this.FireAnimationInterfaceFactoryInterfaceArray, this.FireProceduralAnimationInterfaceFactoryInterfaceArray, this.FireLayerInfo, this.FireRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite10 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME);
        this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite10.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite10 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SCORETEXT_PROCEDURAL_ANIMATION_NAME));
        this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite10.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.ScoreTEXTLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.SCORETEXT_RECTANGLE_NAME);
        this.ScoreTEXTRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.SCORETEXT_ANIMATION_NAME);
        local ScoreTEXTBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local ScoreTEXTCustomTextAnimationFactory = this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray[0];
        ScoreTEXTCustomTextAnimationFactory.basicColor = basicColor;
        this.ScoreTEXTLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(ScoreTEXTCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(ScoreTEXTCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.ScoreTEXTLayerInfo.setHeight_1((ScoreTEXTCustomTextAnimationFactory.getHeight_0()));
        this.ScoreTEXTGDGameLayerFactory = ::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1().jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.ScoreTEXTGDGameLayerList, this.globals.ScoreTEXTGDGameLayerDestroyedList, [this.globals.ScoreTEXTGroupInterface], ScoreTEXTBehaviorList, this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTLayerInfo, this.ScoreTEXTRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), ScoreTEXTCustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite11 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SCORENUM_ANIMATION_NAME);
        this.ScoreNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite11.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite11 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.SCORENUM_PROCEDURAL_ANIMATION_NAME));
        this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite11.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.ScoreNUMLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.SCORENUM_RECTANGLE_NAME);
        this.ScoreNUMRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.SCORENUM_ANIMATION_NAME);
        local ScoreNUMBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local ScoreNUMCustomTextAnimationFactory = this.ScoreNUMAnimationInterfaceFactoryInterfaceArray[0];
        ScoreNUMCustomTextAnimationFactory.basicColor = basicColor;
        this.ScoreNUMLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(ScoreNUMCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(ScoreNUMCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.ScoreNUMLayerInfo.setHeight_1((ScoreNUMCustomTextAnimationFactory.getHeight_0()));
        this.ScoreNUMGDGameLayerFactory = ::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2().jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.ScoreNUMGDGameLayerList, this.globals.ScoreNUMGDGameLayerDestroyedList, [this.globals.ScoreNUMGroupInterface], ScoreNUMBehaviorList, this.ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMLayerInfo, this.ScoreNUMRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), ScoreNUMCustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite12 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.UFO_ANIMATION_NAME);
        this.UFOAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite12.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite12 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.UFO_PROCEDURAL_ANIMATION_NAME));
        this.UFOProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite12.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.UFOLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.UFO_RECTANGLE_NAME);
        this.UFORectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.UFO_ANIMATION_NAME);
        local UFOBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.UFOGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.UFOGDGameLayerList, this.globals.UFOGDGameLayerDestroyedList, [this.globals.UFOGroupInterface], UFOBehaviorList, this.UFOAnimationInterfaceFactoryInterfaceArray, this.UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.UFOLayerInfo, this.UFORectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite13 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BOMB_ANIMATION_NAME);
        this.BombAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite13.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite13 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BOMB_PROCEDURAL_ANIMATION_NAME));
        this.BombProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite13.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BombLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BOMB_RECTANGLE_NAME);
        this.BombRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BOMB_ANIMATION_NAME);
        local BombBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BombGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BombGDGameLayerList, this.globals.BombGDGameLayerDestroyedList, [this.globals.BombGroupInterface], BombBehaviorList, this.BombAnimationInterfaceFactoryInterfaceArray, this.BombProceduralAnimationInterfaceFactoryInterfaceArray, this.BombLayerInfo, this.BombRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite14 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.COUNT_ANIMATION_NAME);
        this.CountAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite14.getAnimationInterfaceFactoryInterfaceArray_0();
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        local baseAnimationInterfaceFactoryInterfaceComposite14 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.COUNT_PROCEDURAL_ANIMATION_NAME));
        this.CountProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite14.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.CountLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.COUNT_RECTANGLE_NAME);
        this.CountRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.COUNT_ANIMATION_NAME);
        local CountBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local CountCustomTextAnimationFactory = this.CountAnimationInterfaceFactoryInterfaceArray[0];
        CountCustomTextAnimationFactory.basicColor = basicColor;
        this.CountLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(CountCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(CountCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.CountLayerInfo.setHeight_1((CountCustomTextAnimationFactory.getHeight_0()));
        this.CountGDGameLayerFactory = ::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3().jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.CountGDGameLayerList, this.globals.CountGDGameLayerDestroyedList, [this.globals.CountGroupInterface], CountBehaviorList, this.CountAnimationInterfaceFactoryInterfaceArray, this.CountProceduralAnimationInterfaceFactoryInterfaceArray, this.CountLayerInfo, this.CountRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), CountCustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite15 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME);
        this.BombTextNUMAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite15.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite15 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME));
        this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite15.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BombTextNUMLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BOMBTEXTNUM_RECTANGLE_NAME);
        this.BombTextNUMRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BOMBTEXTNUM_ANIMATION_NAME);
        local BombTextNUMBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 255, 255, 255);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local BombTextNUMCustomTextAnimationFactory = this.BombTextNUMAnimationInterfaceFactoryInterfaceArray[0];
        BombTextNUMCustomTextAnimationFactory.basicColor = basicColor;
        this.BombTextNUMLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(BombTextNUMCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(BombTextNUMCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.BombTextNUMLayerInfo.setHeight_1((BombTextNUMCustomTextAnimationFactory.getHeight_0()));
        this.BombTextNUMGDGameLayerFactory = ::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4().jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BombTextNUMGDGameLayerList, this.globals.BombTextNUMGDGameLayerDestroyedList, [this.globals.BombTextNUMGroupInterface], BombTextNUMBehaviorList, this.BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMLayerInfo, this.BombTextNUMRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), BombTextNUMCustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite16 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BASE_ANIMATION_NAME);
        this.BaseAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite16.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite16 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BASE_PROCEDURAL_ANIMATION_NAME));
        this.BaseProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite16.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BaseLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BASE_RECTANGLE_NAME);
        this.BaseRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BASE_ANIMATION_NAME);
        local BaseBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BaseGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BaseGDGameLayerList, this.globals.BaseGDGameLayerDestroyedList, [this.globals.BaseGroupInterface], BaseBehaviorList, this.BaseAnimationInterfaceFactoryInterfaceArray, this.BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.BaseLayerInfo, this.BaseRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        this.EnemyGDGameLayerFactoryList.add_1(this.Invader1GDGameLayerFactory);
        this.EnemyGDGameLayerFactoryList.add_1(this.Invader2GDGameLayerFactory);
        this.EnemyGDGameLayerFactoryList.add_1(this.Invader3GDGameLayerFactory);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
}

::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    ScoreTEXTCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, ScoreTEXTCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_1();
            this.ScoreTEXTCustomTextAnimationFactory = ScoreTEXTCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.ScoreTEXTCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.ScoreTEXTCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    ScoreNUMCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2() {
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, ScoreNUMCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_2();
            this.ScoreNUMCustomTextAnimationFactory = ScoreNUMCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.ScoreNUMCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.ScoreNUMCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    CountCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3() {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, CountCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_3();
            this.CountCustomTextAnimationFactory = CountCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.CountCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.CountCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    BombTextNUMCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4() {
            ;
            ;
            ;
    }
        

        function jinit_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, BombTextNUMCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD0SpecialAnimationGDResources_GD0SpecialAnimationGDResources_Anon_init_4();
            this.BombTextNUMCustomTextAnimationFactory = BombTextNUMCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.BombTextNUMCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.BombTextNUMCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}


</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas

//LayoutGDResources name=Title
::GD1SpecialAnimationGDResources &lt;- class(::SpecialAnimation) {
    static jclassname = "GD1SpecialAnimationGDResources";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    static jclinitstate = [0, "GD1SpecialAnimationGDResources"];
    pointFactory = null;
    basicColorUtil = null;
    smallBasicColorCacheFactory = null;
    globals = null;
    specialAnimationResources = null;
    animationInterfaceFactoryInterfaceFactory = null;
    BackgroundAnimationInterfaceFactoryInterfaceArray = null;
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = null;
    BackgroundLayerInfo = null;
    BackgroundRectangleArrayOfArrays = null;
    TitleAnimationInterfaceFactoryInterfaceArray = null;
    TitleProceduralAnimationInterfaceFactoryInterfaceArray = null;
    TitleLayerInfo = null;
    TitleRectangleArrayOfArrays = null;
    Instruction1AnimationInterfaceFactoryInterfaceArray = null;
    Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Instruction1LayerInfo = null;
    Instruction1RectangleArrayOfArrays = null;
    Instruction2AnimationInterfaceFactoryInterfaceArray = null;
    Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Instruction2LayerInfo = null;
    Instruction2RectangleArrayOfArrays = null;
    Instruction1bAnimationInterfaceFactoryInterfaceArray = null;
    Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = null;
    Instruction1bLayerInfo = null;
    Instruction1bRectangleArrayOfArrays = null;
    BackgroundGDGameLayerFactory = null;
    TitleGDGameLayerFactory = null;
    Instruction1GDGameLayerFactory = null;
    Instruction2GDGameLayerFactory = null;
    Instruction1bGDGameLayerFactory = null;

    function initFields_GD1SpecialAnimationGDResources() {
        this.pointFactory = ::PointFactory.getInstance_0();
        this.basicColorUtil = ::BasicColorUtil.getInstance_0();
        this.smallBasicColorCacheFactory = ::SmallBasicColorCacheFactory.getInstance_0();
        this.globals = ::GD1SpecialAnimationGlobals.getInstance_0();
        this.specialAnimationResources = ::GD1SpecialAnimationResources.getInstance_0();
        this.animationInterfaceFactoryInterfaceFactory = ::GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.BackgroundGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.TitleGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.Instruction1GDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.Instruction2GDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
        this.Instruction1bGDGameLayerFactory = ::NullGDGameLayerFactory.staticGet_NULL_GD_GAME_LAYER_FACTORY();
    }
    function staticGet_instance() {
        if (::GD1SpecialAnimationGDResources.jclinitstate[0] != 3) {
            ::jclinit(::GD1SpecialAnimationGDResources);
            if (!("GD1SpecialAnimationGDResources.instance" in ::jstatic)) {
                ::jstatic["GD1SpecialAnimationGDResources.instance"] &lt;- null;
                ::jstatic["GD1SpecialAnimationGDResources.instance"] &lt;- ::NullUtil.getInstance_0().NULL_OBJECT;
            }
        }
        return ::jstatic["GD1SpecialAnimationGDResources.instance"];
    }
    function staticSet_instance(value) {
        if (::GD1SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGDResources);
        ::jstatic["GD1SpecialAnimationGDResources.instance"] &lt;- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GD1SpecialAnimationGDResources, ["instance"]);
    }
    

    function getInstanceOrCreate_0() {
        if (::GD1SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGDResources);
        if ((::GD1SpecialAnimationGDResources.staticGet_instance() == ::NullUtil.getInstance_0().NULL_OBJECT)) {
            ::GD1SpecialAnimationGDResources.staticSet_instance(::GD1SpecialAnimationGDResources().jinit_GD1SpecialAnimationGDResources_0());
        }
        return ::GD1SpecialAnimationGDResources.staticGet_instance();
    }
    

    function getInstance_0() {
        if (::GD1SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGDResources);
        return ::GD1SpecialAnimationGDResources.staticGet_instance();
    }
    

    function jinit_GD1SpecialAnimationGDResources_0() {
        if (::GD1SpecialAnimationGDResources.jclinitstate[0] != 3) ::jclinit(::GD1SpecialAnimationGDResources);
        ::SpecialAnimation.jinit_SpecialAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_GD1SpecialAnimationGDResources();
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        local scale = ::GDConfig.getInstance_0().getScaleThreed_1(::GD1LayoutUtil.getInstance_0().scale);
        this.animationInterfaceFactoryInterfaceFactory.init_1(1);
        local colorAsInt = 0;
        local basicColor = null;
        local size = 0;
        local animationInterfaceFactoryInterfaceComposite1 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        this.BackgroundAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite1.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite1 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.BACKGROUND_PROCEDURAL_ANIMATION_NAME));
        this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite1.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.BackgroundLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.BACKGROUND_RECTANGLE_NAME);
        this.BackgroundRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.BACKGROUND_ANIMATION_NAME);
        local BackgroundBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.BackgroundGDGameLayerFactory = ::GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(::NullAnimationFactory.getFactoryInstance_0(), this.globals.BackgroundGDGameLayerList, this.globals.BackgroundGDGameLayerDestroyedList, [this.globals.BackgroundGroupInterface], BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, ::GDRotationBehaviorFactory.getInstance_0());
        local animationInterfaceFactoryInterfaceComposite2 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.TITLE_ANIMATION_NAME);
        this.TitleAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite2.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite2 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.TITLE_PROCEDURAL_ANIMATION_NAME));
        this.TitleProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite2.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.TitleLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.TITLE_RECTANGLE_NAME);
        this.TitleRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.TITLE_ANIMATION_NAME);
        local TitleBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 178, 0, 0);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local TitleCustomTextAnimationFactory = this.TitleAnimationInterfaceFactoryInterfaceArray[0];
        TitleCustomTextAnimationFactory.basicColor = basicColor;
        this.TitleLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(TitleCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(TitleCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.TitleLayerInfo.setHeight_1((TitleCustomTextAnimationFactory.getHeight_0()));
        this.TitleGDGameLayerFactory = ::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1().jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.TitleGDGameLayerList, this.globals.TitleGDGameLayerDestroyedList, [this.globals.TitleGroupInterface], TitleBehaviorList, this.TitleAnimationInterfaceFactoryInterfaceArray, this.TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.TitleLayerInfo, this.TitleRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), TitleCustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite3 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME);
        this.Instruction1AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite3.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite3 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME));
        this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite3.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Instruction1LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INSTRUCTION1_RECTANGLE_NAME);
        this.Instruction1RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INSTRUCTION1_ANIMATION_NAME);
        local Instruction1BehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 250, 251, 133);
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local Instruction1CustomTextAnimationFactory = this.Instruction1AnimationInterfaceFactoryInterfaceArray[0];
        Instruction1CustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction1LayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(Instruction1CustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(Instruction1CustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.Instruction1LayerInfo.setHeight_1((Instruction1CustomTextAnimationFactory.getHeight_0()));
        this.Instruction1GDGameLayerFactory = ::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2().jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Instruction1GDGameLayerList, this.globals.Instruction1GDGameLayerDestroyedList, [this.globals.Instruction1GroupInterface], Instruction1BehaviorList, this.Instruction1AnimationInterfaceFactoryInterfaceArray, this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1LayerInfo, this.Instruction1RectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), Instruction1CustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite4 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME);
        this.Instruction2AnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite4.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite4 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME));
        this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite4.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Instruction2LayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INSTRUCTION2_RECTANGLE_NAME);
        this.Instruction2RectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INSTRUCTION2_ANIMATION_NAME);
        local Instruction2BehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 145, 218, 76);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local Instruction2CustomTextAnimationFactory = this.Instruction2AnimationInterfaceFactoryInterfaceArray[0];
        Instruction2CustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction2LayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(Instruction2CustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(Instruction2CustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.Instruction2LayerInfo.setHeight_1((Instruction2CustomTextAnimationFactory.getHeight_0()));
        this.Instruction2GDGameLayerFactory = ::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3().jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Instruction2GDGameLayerList, this.globals.Instruction2GDGameLayerDestroyedList, [this.globals.Instruction2GroupInterface], Instruction2BehaviorList, this.Instruction2AnimationInterfaceFactoryInterfaceArray, this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction2LayerInfo, this.Instruction2RectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), Instruction2CustomTextAnimationFactory, scale);
        local animationInterfaceFactoryInterfaceComposite5 = this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME);
        this.Instruction1bAnimationInterfaceFactoryInterfaceArray = animationInterfaceFactoryInterfaceComposite5.getAnimationInterfaceFactoryInterfaceArray_0();
        local baseAnimationInterfaceFactoryInterfaceComposite5 = (this.animationInterfaceFactoryInterfaceFactory.getBasicAnimationInterfaceFactoryInstance_1(this.specialAnimationResources.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME));
        this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = baseAnimationInterfaceFactoryInterfaceComposite5.getBasicAnimationInterfaceFactoryInterfaceArray_0();
        this.Instruction1bLayerInfo = this.animationInterfaceFactoryInterfaceFactory.getRectangle_1(this.specialAnimationResources.INSTRUCTION1B_RECTANGLE_NAME);
        this.Instruction1bRectangleArrayOfArrays = this.animationInterfaceFactoryInterfaceFactory.getRectangleArrayOfArrays_1(this.specialAnimationResources.INSTRUCTION1B_ANIMATION_NAME);
        local Instruction1bBehaviorList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        colorAsInt = this.basicColorUtil.getARGB_4(255, 250, 251, 133);
        basicColor = this.smallBasicColorCacheFactory.getAndOrCreate_1(colorAsInt);
        local Instruction1bCustomTextAnimationFactory = this.Instruction1bAnimationInterfaceFactoryInterfaceArray[0];
        Instruction1bCustomTextAnimationFactory.basicColor = basicColor;
        this.Instruction1bLayerInfo.setWidth_1(::jd2i((::jtofloat((scale != 0 ? (::jtofloat(Instruction1bCustomTextAnimationFactory.getWidth_0())).tofloat() / scale : ::jfdiv((::jtofloat(Instruction1bCustomTextAnimationFactory.getWidth_0())).tofloat(), scale))))));
        this.Instruction1bLayerInfo.setHeight_1((Instruction1bCustomTextAnimationFactory.getHeight_0()));
        this.Instruction1bGDGameLayerFactory = ::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4().jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4_12(::NullAnimationFactory.getFactoryInstance_0(), this.globals.Instruction1bGDGameLayerList, this.globals.Instruction1bGDGameLayerDestroyedList, [this.globals.Instruction1bGroupInterface], Instruction1bBehaviorList, this.Instruction1bAnimationInterfaceFactoryInterfaceArray, this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1bLayerInfo, this.Instruction1bRectangleArrayOfArrays, ::GDAnimationBehaviorBaseFactory.getInstance_0(), Instruction1bCustomTextAnimationFactory, scale);
        this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        return this;
    }
}

::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    TitleCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1() {
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, TitleCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_1();
            this.TitleCustomTextAnimationFactory = TitleCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.TitleCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.TitleCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    Instruction1CustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2() {
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, Instruction1CustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_2();
            this.Instruction1CustomTextAnimationFactory = Instruction1CustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.Instruction1CustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.Instruction1CustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    Instruction2CustomTextAnimationFactory = null;
    scale = 0.0;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    pointFactory = null;

    function initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3() {
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, Instruction2CustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_3();
            this.Instruction2CustomTextAnimationFactory = Instruction2CustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.Instruction2CustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.Instruction2CustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}

::GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4 &lt;- class(::GDCustomGameLayerFactory) {
    static jclassname = "GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4";
    static jpackage = "org.allbinary.game.canvas";
    static jinterfaces = " ";
    Instruction1bCustomTextAnimationFactory = null;
    scale = 0.0;
    pointFactory = null;

    function initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4() {
            ;
            ;
            ;
    }
        

        function jinit_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4_12(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9, Instruction1bCustomTextAnimationFactory, scale) {
            ::GDCustomGameLayerFactory.jinit_GDCustomGameLayerFactory_10.call(this, jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.initFields_GD1SpecialAnimationGDResources_GD1SpecialAnimationGDResources_Anon_init_4();
            this.Instruction1bCustomTextAnimationFactory = Instruction1bCustomTextAnimationFactory;
            this.scale = scale;
            this.pointFactory = ::PointFactory.getInstance_0();
            return this;
        }
        

        function init_3(gdObject, scaleX, scaleY) {
            local customTextAnimationFactory = this.animationInterfaceFactoryInterfaceArray[0];
            gdObject.width = ::jd2i((::jtofloat((this.scale != 0 ? (::jtofloat(this.Instruction1bCustomTextAnimationFactory.getWidth_0())).tofloat() / this.scale : ::jfdiv((::jtofloat(this.Instruction1bCustomTextAnimationFactory.getWidth_0())).tofloat(), this.scale)))));
            gdObject.height = (customTextAnimationFactory.getHeight_0());
            local rectangle = ::Rectangle().jinit_Rectangle_3(this.pointFactory.ZERO_ZERO, (this.layerInfo.getWidth_0()), (this.layerInfo.getHeight_0()));
            return rectangle;
        }
}


</xsl:text>
</xsl:template>
</xsl:stylesheet>
