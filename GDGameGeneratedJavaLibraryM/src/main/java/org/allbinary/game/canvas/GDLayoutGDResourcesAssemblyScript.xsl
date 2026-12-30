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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.RotationAnimationFactory
// import org.allbinary.animation.image.GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// import org.allbinary.animation.NullAnimationFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.GDCustomGameLayerFactory
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
// import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// import org.allbinary.game.layer.GDAnimationBehaviorBase
// import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
// import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
// import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.media.ScaleProperties
// import org.allbinary.game.layer.GDRotationBehaviorFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.game.layer.NullGDGameLayerFactory
// import org.allbinary.logic.NullUtil

//LayoutGDResources name=Phase1
@global export class GD0SpecialAnimationGDResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGDResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationGDResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationGDResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationGDResources.jclinitDone = true;
        GD0SpecialAnimationGDResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationGDResources.jclinit();
        return GD0SpecialAnimationGDResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationGDResources.jclinit();
        GD0SpecialAnimationGDResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationGDResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    specialAnimationResources: GD0SpecialAnimationResources | null = null;
    animationInterfaceFactoryInterfaceFactory: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory | null = null;
    EnemyGDGameLayerFactoryList: BasicArrayList | null = null;
    Invader1AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader1LayerInfo: Rectangle | null = null;
    Invader1RectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Invader2AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader2LayerInfo: Rectangle | null = null;
    Invader2RectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Invader3AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Invader3LayerInfo: Rectangle | null = null;
    Invader3RectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    ShipAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    ShipProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    ShipLayerInfo: Rectangle | null = null;
    ShipRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BackgroundAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BackgroundLayerInfo: Rectangle | null = null;
    BackgroundRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BulletAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    BulletProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BulletLayerInfo: Rectangle | null = null;
    BulletRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    LeftAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    LeftProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    LeftLayerInfo: Rectangle | null = null;
    LeftRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    RightAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    RightProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    RightLayerInfo: Rectangle | null = null;
    RightRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    FireAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    FireProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    FireLayerInfo: Rectangle | null = null;
    FireRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    ScoreTEXTAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    ScoreTEXTLayerInfo: Rectangle | null = null;
    ScoreTEXTRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    ScoreNUMAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    ScoreNUMLayerInfo: Rectangle | null = null;
    ScoreNUMRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    UFOAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    UFOProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    UFOLayerInfo: Rectangle | null = null;
    UFORectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BombAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    BombProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BombLayerInfo: Rectangle | null = null;
    BombRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    CountAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    CountProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    CountLayerInfo: Rectangle | null = null;
    CountRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BombTextNUMAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BombTextNUMLayerInfo: Rectangle | null = null;
    BombTextNUMRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BaseAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    BaseProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BaseLayerInfo: Rectangle | null = null;
    BaseRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Invader1GDGameLayerFactory: GDGameLayerFactory | null = null;
    Invader2GDGameLayerFactory: GDGameLayerFactory | null = null;
    Invader3GDGameLayerFactory: GDGameLayerFactory | null = null;
    ShipGDGameLayerFactory: GDGameLayerFactory | null = null;
    BackgroundGDGameLayerFactory: GDGameLayerFactory | null = null;
    BulletGDGameLayerFactory: GDGameLayerFactory | null = null;
    LeftGDGameLayerFactory: GDGameLayerFactory | null = null;
    RightGDGameLayerFactory: GDGameLayerFactory | null = null;
    FireGDGameLayerFactory: GDGameLayerFactory | null = null;
    ScoreTEXTGDGameLayerFactory: GDGameLayerFactory | null = null;
    ScoreNUMGDGameLayerFactory: GDGameLayerFactory | null = null;
    UFOGDGameLayerFactory: GDGameLayerFactory | null = null;
    BombGDGameLayerFactory: GDGameLayerFactory | null = null;
    CountGDGameLayerFactory: GDGameLayerFactory | null = null;
    BombTextNUMGDGameLayerFactory: GDGameLayerFactory | null = null;
    BaseGDGameLayerFactory: GDGameLayerFactory | null = null;

    jfields_GD0SpecialAnimationGDResources(): void {
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.specialAnimationResources = GD0SpecialAnimationResources.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = new GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
    this.EnemyGDGameLayerFactoryList = new BasicArrayListD().jinit_BasicArrayListD_0();
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.Invader1GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.Invader2GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.Invader3GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.ShipGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.BackgroundGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.BulletGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.LeftGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.RightGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.FireGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.ScoreTEXTGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.ScoreNUMGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.UFOGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.BombGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.CountGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.BombTextNUMGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.BaseGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    }
    

    static getInstanceOrCreate(): GD0SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationGDResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationGDResources().jinit_GD0SpecialAnimationGDResources_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationGDResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationGDResources | null&gt;(GD0SpecialAnimationGDResources.instance);
    }
    

    static getInstance(): GD0SpecialAnimationGDResources | null {
        return changetype&lt;GD0SpecialAnimationGDResources | null&gt;(GD0SpecialAnimationGDResources.instance);
    }
    

    jinit_GD0SpecialAnimationGDResources_0(): GD0SpecialAnimationGDResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getScaleThreed(jnp&lt;GD0LayoutUtil | null&gt;(GD0LayoutUtil.getInstance()).scale); if (JThrowable.pending !== null) return this;
        this.animationInterfaceFactoryInterfaceFactory!.init_1(0); if (JThrowable.pending !== null) return this;
        let colorAsInt: i32 = 0;
        let basicColor: BasicColor | null = null;
        let size: i32 = 0;
        let animationInterfaceFactoryInterfaceComposite1: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER1_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite1!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader1AnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite1: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER1_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite1!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INVADER1_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Invader1LayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INVADER1_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Invader1RectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Invader1BehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.Invader1GDGameLayerList, this.globals!.Invader1GDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.EnemyGroupInterface, this.globals!.Invader1GroupInterface]), Invader1BehaviorList, this.Invader1AnimationInterfaceFactoryInterfaceArray, this.Invader1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader1LayerInfo, this.Invader1RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.Invader1GDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite2: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER2_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite2!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader2AnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite2: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER2_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite2!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INVADER2_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Invader2LayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INVADER2_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Invader2RectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Invader2BehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.Invader2GDGameLayerList, this.globals!.Invader2GDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.EnemyGroupInterface, this.globals!.Invader2GroupInterface]), Invader2BehaviorList, this.Invader2AnimationInterfaceFactoryInterfaceArray, this.Invader2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader2LayerInfo, this.Invader2RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.Invader2GDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite3: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER3_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite3!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader3AnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite3: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INVADER3_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite3!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INVADER3_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Invader3LayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INVADER3_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Invader3RectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Invader3BehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.Invader3GDGameLayerList, this.globals!.Invader3GDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.EnemyGroupInterface, this.globals!.Invader3GroupInterface]), Invader3BehaviorList, this.Invader3AnimationInterfaceFactoryInterfaceArray, this.Invader3ProceduralAnimationInterfaceFactoryInterfaceArray, this.Invader3LayerInfo, this.Invader3RectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.Invader3GDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite4: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SHIP_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite4!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ShipAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite4: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SHIP_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite4!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ShipProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.SHIP_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.ShipLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.SHIP_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.ShipRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let ShipBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.ShipGDGameLayerList, this.globals!.ShipGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.ShipGroupInterface]), ShipBehaviorList, this.ShipAnimationInterfaceFactoryInterfaceArray, this.ShipProceduralAnimationInterfaceFactoryInterfaceArray, this.ShipLayerInfo, this.ShipRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.ShipGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite5: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite5!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BackgroundAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite5: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BACKGROUND_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite5!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BACKGROUND_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BackgroundLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BackgroundRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let BackgroundBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.BackgroundGDGameLayerList, this.globals!.BackgroundGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BackgroundGroupInterface]), BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.BackgroundGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite6: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BULLET_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite6!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BulletAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite6: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BULLET_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite6!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BulletProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BULLET_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BulletLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BULLET_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BulletRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let BulletBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.BulletGDGameLayerList, this.globals!.BulletGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BulletGroupInterface]), BulletBehaviorList, this.BulletAnimationInterfaceFactoryInterfaceArray, this.BulletProceduralAnimationInterfaceFactoryInterfaceArray, this.BulletLayerInfo, this.BulletRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.BulletGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite7: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.LEFT_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite7!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.LeftAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite7: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.LEFT_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite7!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.LeftProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.LEFT_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.LeftLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.LEFT_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.LeftRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let LeftBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.LeftGDGameLayerList, this.globals!.LeftGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.LeftGroupInterface]), LeftBehaviorList, this.LeftAnimationInterfaceFactoryInterfaceArray, this.LeftProceduralAnimationInterfaceFactoryInterfaceArray, this.LeftLayerInfo, this.LeftRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.LeftGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite8: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.RIGHT_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite8!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.RightAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite8: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.RIGHT_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite8!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.RightProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.RIGHT_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.RightLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.RIGHT_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.RightRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let RightBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.RightGDGameLayerList, this.globals!.RightGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.RightGroupInterface]), RightBehaviorList, this.RightAnimationInterfaceFactoryInterfaceArray, this.RightProceduralAnimationInterfaceFactoryInterfaceArray, this.RightLayerInfo, this.RightRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.RightGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite9: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.FIRE_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite9!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.FireAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite9: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.FIRE_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite9!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.FireProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.FIRE_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.FireLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.FIRE_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.FireRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let FireBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.FireGDGameLayerList, this.globals!.FireGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.FireGroupInterface]), FireBehaviorList, this.FireAnimationInterfaceFactoryInterfaceArray, this.FireProceduralAnimationInterfaceFactoryInterfaceArray, this.FireLayerInfo, this.FireRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.FireGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite10: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SCORETEXT_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite10!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite10: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SCORETEXT_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite10!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.SCORETEXT_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.ScoreTEXTLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.SCORETEXT_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.ScoreTEXTRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let ScoreTEXTBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 255, 255, 255); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let ScoreTEXTCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        ScoreTEXTCustomTextAnimationFactory!.basicColor = basicColor;
        this.ScoreTEXTLayerInfo!.setWidth((&lt;i32&gt;((f32(ScoreTEXTCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.ScoreTEXTLayerInfo!.setHeight((&lt;i32&gt;((ScoreTEXTCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD0SpecialAnimationGDResources_Anon_init_1().jinit_GD0SpecialAnimationGDResources_Anon_init_1_12(NullAnimationFactory.getFactoryInstance(), this.globals!.ScoreTEXTGDGameLayerList, this.globals!.ScoreTEXTGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.ScoreTEXTGroupInterface]), ScoreTEXTBehaviorList, this.ScoreTEXTAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreTEXTLayerInfo, this.ScoreTEXTRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), ScoreTEXTCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.ScoreTEXTGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite11: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SCORENUM_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite11!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ScoreNUMAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite11: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.SCORENUM_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite11!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.SCORENUM_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.ScoreNUMLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.SCORENUM_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.ScoreNUMRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let ScoreNUMBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 255, 255, 255); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let ScoreNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.ScoreNUMAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        ScoreNUMCustomTextAnimationFactory!.basicColor = basicColor;
        this.ScoreNUMLayerInfo!.setWidth((&lt;i32&gt;((f32(ScoreNUMCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.ScoreNUMLayerInfo!.setHeight((&lt;i32&gt;((ScoreNUMCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD0SpecialAnimationGDResources_Anon_init_2().jinit_GD0SpecialAnimationGDResources_Anon_init_2_12(NullAnimationFactory.getFactoryInstance(), this.globals!.ScoreNUMGDGameLayerList, this.globals!.ScoreNUMGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.ScoreNUMGroupInterface]), ScoreNUMBehaviorList, this.ScoreNUMAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.ScoreNUMLayerInfo, this.ScoreNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), ScoreNUMCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.ScoreNUMGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite12: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.UFO_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite12!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.UFOAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite12: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.UFO_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite12!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.UFOProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.UFO_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.UFOLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.UFO_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.UFORectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let UFOBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.UFOGDGameLayerList, this.globals!.UFOGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.UFOGroupInterface]), UFOBehaviorList, this.UFOAnimationInterfaceFactoryInterfaceArray, this.UFOProceduralAnimationInterfaceFactoryInterfaceArray, this.UFOLayerInfo, this.UFORectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.UFOGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite13: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BOMB_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite13!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BombAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite13: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BOMB_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite13!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BombProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BOMB_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BombLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BOMB_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BombRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let BombBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.BombGDGameLayerList, this.globals!.BombGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BombGroupInterface]), BombBehaviorList, this.BombAnimationInterfaceFactoryInterfaceArray, this.BombProceduralAnimationInterfaceFactoryInterfaceArray, this.BombLayerInfo, this.BombRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.BombGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite14: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.COUNT_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite14!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.CountAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite14: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.COUNT_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite14!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.CountProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.COUNT_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.CountLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.COUNT_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.CountRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let CountBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 255, 255, 255); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let CountCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.CountAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        CountCustomTextAnimationFactory!.basicColor = basicColor;
        this.CountLayerInfo!.setWidth((&lt;i32&gt;((f32(CountCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.CountLayerInfo!.setHeight((&lt;i32&gt;((CountCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD0SpecialAnimationGDResources_Anon_init_3().jinit_GD0SpecialAnimationGDResources_Anon_init_3_12(NullAnimationFactory.getFactoryInstance(), this.globals!.CountGDGameLayerList, this.globals!.CountGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.CountGroupInterface]), CountBehaviorList, this.CountAnimationInterfaceFactoryInterfaceArray, this.CountProceduralAnimationInterfaceFactoryInterfaceArray, this.CountLayerInfo, this.CountRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), CountCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.CountGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite15: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BOMBTEXTNUM_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite15!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BombTextNUMAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite15: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite15!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BOMBTEXTNUM_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BombTextNUMLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BOMBTEXTNUM_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BombTextNUMRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let BombTextNUMBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 255, 255, 255); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let BombTextNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.BombTextNUMAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        BombTextNUMCustomTextAnimationFactory!.basicColor = basicColor;
        this.BombTextNUMLayerInfo!.setWidth((&lt;i32&gt;((f32(BombTextNUMCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.BombTextNUMLayerInfo!.setHeight((&lt;i32&gt;((BombTextNUMCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD0SpecialAnimationGDResources_Anon_init_4().jinit_GD0SpecialAnimationGDResources_Anon_init_4_12(NullAnimationFactory.getFactoryInstance(), this.globals!.BombTextNUMGDGameLayerList, this.globals!.BombTextNUMGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BombTextNUMGroupInterface]), BombTextNUMBehaviorList, this.BombTextNUMAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray, this.BombTextNUMLayerInfo, this.BombTextNUMRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), BombTextNUMCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.BombTextNUMGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite16: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BASE_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite16!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BaseAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite16: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BASE_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite16!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BaseProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BASE_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BaseLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BASE_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BaseRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>        let BaseBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.BaseGDGameLayerList, this.globals!.BaseGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BaseGroupInterface]), BaseBehaviorList, this.BaseAnimationInterfaceFactoryInterfaceArray, this.BaseProceduralAnimationInterfaceFactoryInterfaceArray, this.BaseLayerInfo, this.BaseRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.BaseGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerFactoryList!.add(this.Invader1GDGameLayerFactory); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerFactoryList!.add(this.Invader2GDGameLayerFactory); if (JThrowable.pending !== null) return this;
        this.EnemyGDGameLayerFactoryList!.add(this.Invader3GDGameLayerFactory); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
}

@global export class GD0SpecialAnimationGDResources_Anon_init_1 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGDResources_Anon_init_1";
    }
    ScoreTEXTCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD0SpecialAnimationGDResources_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD0SpecialAnimationGDResources_Anon_init_1_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, ScoreTEXTCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD0SpecialAnimationGDResources_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD0SpecialAnimationGDResources_Anon_init_1();
            this.ScoreTEXTCustomTextAnimationFactory = ScoreTEXTCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.ScoreTEXTCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD0SpecialAnimationGDResources_Anon_init_2 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGDResources_Anon_init_2";
    }
    ScoreNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD0SpecialAnimationGDResources_Anon_init_2(): void {
        
        
        
    }
        

        jinit_GD0SpecialAnimationGDResources_Anon_init_2_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, ScoreNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD0SpecialAnimationGDResources_Anon_init_2 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD0SpecialAnimationGDResources_Anon_init_2();
            this.ScoreNUMCustomTextAnimationFactory = ScoreNUMCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.ScoreNUMCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD0SpecialAnimationGDResources_Anon_init_3 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGDResources_Anon_init_3";
    }
    CountCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD0SpecialAnimationGDResources_Anon_init_3(): void {
        
        
        
    }
        

        jinit_GD0SpecialAnimationGDResources_Anon_init_3_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, CountCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD0SpecialAnimationGDResources_Anon_init_3 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD0SpecialAnimationGDResources_Anon_init_3();
            this.CountCustomTextAnimationFactory = CountCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.CountCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD0SpecialAnimationGDResources_Anon_init_4 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationGDResources_Anon_init_4";
    }
    BombTextNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD0SpecialAnimationGDResources_Anon_init_4(): void {
        
        
        
    }
        

        jinit_GD0SpecialAnimationGDResources_Anon_init_4_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, BombTextNUMCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD0SpecialAnimationGDResources_Anon_init_4 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD0SpecialAnimationGDResources_Anon_init_4();
            this.BombTextNUMCustomTextAnimationFactory = BombTextNUMCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.BombTextNUMCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.AnimationInterfaceFactoryInterface
// import org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BaseAnimationInterfaceFactoryInterfaceComposite
// import org.allbinary.animation.BasicAnimationInterfaceFactoryInterface
// import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
// import org.allbinary.animation.RotationAnimationFactory
// import org.allbinary.animation.image.GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.animation.compound.SliderAnimationInterfaceFactory
// import org.allbinary.animation.NullAnimationFactory
// import org.allbinary.animation.NullRotationAnimationFactory
// import org.allbinary.animation.text.CustomTextAnimationFactory
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.GDCustomGameLayerFactory
// import org.allbinary.game.identification.Group
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDSingleAnimationBehaviorFactory
// import org.allbinary.game.layer.GDIndividualAnimationBehaviorFactory
// import org.allbinary.game.layer.GDAnimationBehaviorBase
// import org.allbinary.game.layer.GDAnimationBehaviorBaseFactory
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDSoftJoystickAnimationBehaviorBaseFactory
// import org.allbinary.game.layer.form.GDSliderAnimationBehaviorFactory
// import org.allbinary.game.layer.form.GDTextInputAnimationBehaviorFactory
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layout.GDObject
// import org.allbinary.graphics.GPoint
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.media.ScaleProperties
// import org.allbinary.game.layer.GDRotationBehaviorFactory
// import org.allbinary.game.configuration.feature.Features
// import org.allbinary.graphics.opengles.OpenGLFeatureFactory
// import org.allbinary.game.layer.NullGDGameLayerFactory
// import org.allbinary.logic.NullUtil

//LayoutGDResources name=Title
@global export class GD1SpecialAnimationGDResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGDResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationGDResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationGDResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationGDResources.jclinitDone = true;
        GD1SpecialAnimationGDResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationGDResources.jclinit();
        return GD1SpecialAnimationGDResources.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationGDResources.jclinit();
        GD1SpecialAnimationGDResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationGDResources.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    pointFactory: PointFactory | null = null;
    basicColorUtil: BasicColorUtil | null = null;
    smallBasicColorCacheFactory: SmallBasicColorCacheFactory | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    specialAnimationResources: GD1SpecialAnimationResources | null = null;
    animationInterfaceFactoryInterfaceFactory: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory | null = null;
    BackgroundAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    BackgroundLayerInfo: Rectangle | null = null;
    BackgroundRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    TitleAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    TitleProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    TitleLayerInfo: Rectangle | null = null;
    TitleRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Instruction1AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction1LayerInfo: Rectangle | null = null;
    Instruction1RectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Instruction2AnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction2LayerInfo: Rectangle | null = null;
    Instruction2RectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    Instruction1bAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null = null;
    Instruction1bLayerInfo: Rectangle | null = null;
    Instruction1bRectangleArrayOfArrays: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null = null;
    BackgroundGDGameLayerFactory: GDGameLayerFactory | null = null;
    TitleGDGameLayerFactory: GDGameLayerFactory | null = null;
    Instruction1GDGameLayerFactory: GDGameLayerFactory | null = null;
    Instruction2GDGameLayerFactory: GDGameLayerFactory | null = null;
    Instruction1bGDGameLayerFactory: GDGameLayerFactory | null = null;

    jfields_GD1SpecialAnimationGDResources(): void {
    this.pointFactory = PointFactory.getInstance();
    this.basicColorUtil = BasicColorUtil.getInstance();
    this.smallBasicColorCacheFactory = SmallBasicColorCacheFactory.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.specialAnimationResources = GD1SpecialAnimationResources.getInstance();
    this.animationInterfaceFactoryInterfaceFactory = new GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory().jinit_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_0();
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    this.BackgroundGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.TitleGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.Instruction1GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.Instruction2GDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    this.Instruction1bGDGameLayerFactory = NullGDGameLayerFactory.NULL_GD_GAME_LAYER_FACTORY;
    }
    

    static getInstanceOrCreate(): GD1SpecialAnimationGDResources | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationGDResources.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationGDResources().jinit_GD1SpecialAnimationGDResources_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationGDResources.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationGDResources | null&gt;(GD1SpecialAnimationGDResources.instance);
    }
    

    static getInstance(): GD1SpecialAnimationGDResources | null {
        return changetype&lt;GD1SpecialAnimationGDResources | null&gt;(GD1SpecialAnimationGDResources.instance);
    }
    

    jinit_GD1SpecialAnimationGDResources_0(): GD1SpecialAnimationGDResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationGDResources(); if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.START, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        let scale: f32 = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getScaleThreed(jnp&lt;GD1LayoutUtil | null&gt;(GD1LayoutUtil.getInstance()).scale); if (JThrowable.pending !== null) return this;
        this.animationInterfaceFactoryInterfaceFactory!.init_1(1); if (JThrowable.pending !== null) return this;
        let colorAsInt: i32 = 0;
        let basicColor: BasicColor | null = null;
        let size: i32 = 0;
        let animationInterfaceFactoryInterfaceComposite1: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite1!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BackgroundAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>        let baseAnimationInterfaceFactoryInterfaceComposite1: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.BACKGROUND_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite1!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.BACKGROUND_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.BackgroundLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.BACKGROUND_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.BackgroundRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let BackgroundBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = new GDCustomGameLayerFactory().jinit_GDCustomGameLayerFactory_10(NullAnimationFactory.getFactoryInstance(), this.globals!.BackgroundGDGameLayerList, this.globals!.BackgroundGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.BackgroundGroupInterface]), BackgroundBehaviorList, this.BackgroundAnimationInterfaceFactoryInterfaceArray, this.BackgroundProceduralAnimationInterfaceFactoryInterfaceArray, this.BackgroundLayerInfo, this.BackgroundRectangleArrayOfArrays, GDRotationBehaviorFactory.getInstance()); if (JThrowable.pending !== null) return this; this.BackgroundGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite2: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.TITLE_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite2!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.TitleAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite2: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.TITLE_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite2!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.TitleProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.TITLE_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.TitleLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.TITLE_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.TitleRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let TitleBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 178, 0, 0); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let TitleCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.TitleAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        TitleCustomTextAnimationFactory!.basicColor = basicColor;
        this.TitleLayerInfo!.setWidth((&lt;i32&gt;((f32(TitleCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.TitleLayerInfo!.setHeight((&lt;i32&gt;((TitleCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD1SpecialAnimationGDResources_Anon_init_1().jinit_GD1SpecialAnimationGDResources_Anon_init_1_12(NullAnimationFactory.getFactoryInstance(), this.globals!.TitleGDGameLayerList, this.globals!.TitleGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.TitleGroupInterface]), TitleBehaviorList, this.TitleAnimationInterfaceFactoryInterfaceArray, this.TitleProceduralAnimationInterfaceFactoryInterfaceArray, this.TitleLayerInfo, this.TitleRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), TitleCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.TitleGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite3: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION1_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite3!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction1AnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite3: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION1_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite3!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INSTRUCTION1_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Instruction1LayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INSTRUCTION1_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Instruction1RectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction1BehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 250, 251, 133); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction1CustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.Instruction1AnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        Instruction1CustomTextAnimationFactory!.basicColor = basicColor;
        this.Instruction1LayerInfo!.setWidth((&lt;i32&gt;((f32(Instruction1CustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.Instruction1LayerInfo!.setHeight((&lt;i32&gt;((Instruction1CustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD1SpecialAnimationGDResources_Anon_init_2().jinit_GD1SpecialAnimationGDResources_Anon_init_2_12(NullAnimationFactory.getFactoryInstance(), this.globals!.Instruction1GDGameLayerList, this.globals!.Instruction1GDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.Instruction1GroupInterface]), Instruction1BehaviorList, this.Instruction1AnimationInterfaceFactoryInterfaceArray, this.Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1LayerInfo, this.Instruction1RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction1CustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.Instruction1GDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite4: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION2_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite4!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction2AnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite4: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION2_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite4!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INSTRUCTION2_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Instruction2LayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INSTRUCTION2_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Instruction2RectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction2BehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 145, 218, 76); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction2CustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.Instruction2AnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        Instruction2CustomTextAnimationFactory!.basicColor = basicColor;
        this.Instruction2LayerInfo!.setWidth((&lt;i32&gt;((f32(Instruction2CustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.Instruction2LayerInfo!.setHeight((&lt;i32&gt;((Instruction2CustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD1SpecialAnimationGDResources_Anon_init_3().jinit_GD1SpecialAnimationGDResources_Anon_init_3_12(NullAnimationFactory.getFactoryInstance(), this.globals!.Instruction2GDGameLayerList, this.globals!.Instruction2GDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.Instruction2GroupInterface]), Instruction2BehaviorList, this.Instruction2AnimationInterfaceFactoryInterfaceArray, this.Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction2LayerInfo, this.Instruction2RectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction2CustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.Instruction2GDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        let animationInterfaceFactoryInterfaceComposite5: AnimationInterfaceFactoryInterfaceComposite | null = changetype&lt;AnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION1B_ANIMATION_NAME)); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null&gt;(animationInterfaceFactoryInterfaceComposite5!.getAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction1bAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        let baseAnimationInterfaceFactoryInterfaceComposite5: BaseAnimationInterfaceFactoryInterfaceComposite | null = (changetype&lt;BaseAnimationInterfaceFactoryInterfaceComposite | null&gt;(this.animationInterfaceFactoryInterfaceFactory!.getBasicAnimationInterfaceFactoryInstance(this.specialAnimationResources!.INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME))); if (JThrowable.pending !== null) return this;
        { const jt = changetype&lt;StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null&gt;(baseAnimationInterfaceFactoryInterfaceComposite5!.getBasicAnimationInterfaceFactoryInterfaceArray()); if (JThrowable.pending !== null) return this; this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangle(this.specialAnimationResources!.INSTRUCTION1B_RECTANGLE_NAME); if (JThrowable.pending !== null) return this; this.Instruction1bLayerInfo = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.animationInterfaceFactoryInterfaceFactory!.getRectangleArrayOfArrays(this.specialAnimationResources!.INSTRUCTION1B_ANIMATION_NAME); if (JThrowable.pending !== null) return this; this.Instruction1bRectangleArrayOfArrays = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction1bBehaviorList: BasicArrayList | null = new BasicArrayListD().jinit_BasicArrayListD_0(); if (JThrowable.pending !== null) return this;
        { const jt = this.basicColorUtil!.getARGB(255, 250, 251, 133); if (JThrowable.pending !== null) return this; colorAsInt = jt; }; if (JThrowable.pending !== null) return this;
        { const jt = this.smallBasicColorCacheFactory!.getAndOrCreate(colorAsInt); if (JThrowable.pending !== null) return this; basicColor = jt; }; if (JThrowable.pending !== null) return this;
        let Instruction1bCustomTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.Instruction1bAnimationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return this;
        Instruction1bCustomTextAnimationFactory!.basicColor = basicColor;
        this.Instruction1bLayerInfo!.setWidth((&lt;i32&gt;((f32(Instruction1bCustomTextAnimationFactory!.getWidth()) / scale)))); if (JThrowable.pending !== null) return this;
        this.Instruction1bLayerInfo!.setHeight((&lt;i32&gt;((Instruction1bCustomTextAnimationFactory!.getHeight())))); if (JThrowable.pending !== null) return this;
        { const jt = new GD1SpecialAnimationGDResources_Anon_init_4().jinit_GD1SpecialAnimationGDResources_Anon_init_4_12(NullAnimationFactory.getFactoryInstance(), this.globals!.Instruction1bGDGameLayerList, this.globals!.Instruction1bGDGameLayerDestroyedList, StaticArray.fromArray&lt;Group | null&gt;([this.globals!.Instruction1bGroupInterface]), Instruction1bBehaviorList, this.Instruction1bAnimationInterfaceFactoryInterfaceArray, this.Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray, this.Instruction1bLayerInfo, this.Instruction1bRectangleArrayOfArrays, GDAnimationBehaviorBaseFactory.getInstance(), Instruction1bCustomTextAnimationFactory, scale); if (JThrowable.pending !== null) return this; this.Instruction1bGDGameLayerFactory = jt; }; if (JThrowable.pending !== null) return this;
        this.logUtil!.putF(this.commonStrings!.END, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
}

@global export class GD1SpecialAnimationGDResources_Anon_init_1 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGDResources_Anon_init_1";
    }
    TitleCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD1SpecialAnimationGDResources_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD1SpecialAnimationGDResources_Anon_init_1_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, TitleCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD1SpecialAnimationGDResources_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD1SpecialAnimationGDResources_Anon_init_1();
            this.TitleCustomTextAnimationFactory = TitleCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.TitleCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD1SpecialAnimationGDResources_Anon_init_2 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGDResources_Anon_init_2";
    }
    Instruction1CustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD1SpecialAnimationGDResources_Anon_init_2(): void {
        
        
        
    }
        

        jinit_GD1SpecialAnimationGDResources_Anon_init_2_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, Instruction1CustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD1SpecialAnimationGDResources_Anon_init_2 {
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD1SpecialAnimationGDResources_Anon_init_2();
            this.Instruction1CustomTextAnimationFactory = Instruction1CustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.Instruction1CustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD1SpecialAnimationGDResources_Anon_init_3 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGDResources_Anon_init_3";
    }
    Instruction2CustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD1SpecialAnimationGDResources_Anon_init_3(): void {
        
        
        
    }
        

        jinit_GD1SpecialAnimationGDResources_Anon_init_3_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, Instruction2CustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD1SpecialAnimationGDResources_Anon_init_3 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD1SpecialAnimationGDResources_Anon_init_3();
            this.Instruction2CustomTextAnimationFactory = Instruction2CustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.Instruction2CustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

@global export class GD1SpecialAnimationGDResources_Anon_init_4 extends GDCustomGameLayerFactory {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationGDResources_Anon_init_4";
    }
    Instruction1bCustomTextAnimationFactory: CustomTextAnimationFactory | null = null;
    scale: f32 = 0.0;
    pointFactory: PointFactory | null = null;

    jfields_GD1SpecialAnimationGDResources_Anon_init_4(): void {
        
        
        
    }
        

        jinit_GD1SpecialAnimationGDResources_Anon_init_4_12(jarg0: AnimationInterfaceFactoryInterface | null, jarg1: BasicArrayList | null, jarg2: BasicArrayList | null, jarg3: StaticArray&lt;Group | null&gt; | null, jarg4: BasicArrayList | null, jarg5: StaticArray&lt;AnimationInterfaceFactoryInterface | null&gt; | null, jarg6: StaticArray&lt;BasicAnimationInterfaceFactoryInterface | null&gt; | null, jarg7: Rectangle | null, jarg8: StaticArray&lt;StaticArray&lt;Rectangle | null&gt; | null&gt; | null, jarg9: GDAnimationBehaviorBaseFactory | null, Instruction1bCustomTextAnimationFactory: CustomTextAnimationFactory | null, scale: f32): GD1SpecialAnimationGDResources_Anon_init_4 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDCustomGameLayerFactory_10(jarg0, jarg1, jarg2, jarg3, jarg4, jarg5, jarg6, jarg7, jarg8, jarg9);
            this.jfields_GD1SpecialAnimationGDResources_Anon_init_4();
            this.Instruction1bCustomTextAnimationFactory = Instruction1bCustomTextAnimationFactory;
            this.scale = scale;
            { const jt = PointFactory.getInstance(); if (JThrowable.pending !== null) return this; this.pointFactory = jt; }; if (JThrowable.pending !== null) return this;
            return this;
        }
        

        init(gdObject: GDObject | null, scaleX: f32, scaleY: f32): Rectangle | null {
            if (JThrowable.pending !== null) return null;
            let customTextAnimationFactory: CustomTextAnimationFactory | null = changetype&lt;CustomTextAnimationFactory | null&gt;(JArrays.get(this.animationInterfaceFactoryInterfaceArray, 0)); if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((f32(this.Instruction1bCustomTextAnimationFactory!.getWidth()) / this.scale))); if (JThrowable.pending !== null) return null; jo!.width = jt; }; if (JThrowable.pending !== null) return null;
            { const jo = gdObject; const jt = (&lt;i32&gt;((customTextAnimationFactory!.getHeight()))); if (JThrowable.pending !== null) return null; jo!.height = jt; }; if (JThrowable.pending !== null) return null;
            let rectangle: Rectangle | null = new Rectangle().jinit_Rectangle_3(this.pointFactory!.ZERO_ZERO, (&lt;i32&gt;((this.layerInfo!.getWidth()))), (&lt;i32&gt;((this.layerInfo!.getHeight())))); if (JThrowable.pending !== null) return null;
            return rectangle;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
